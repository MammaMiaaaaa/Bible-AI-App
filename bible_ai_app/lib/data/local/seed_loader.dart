import 'dart:convert';

import 'package:csv/csv.dart';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bible_database.dart';

class SeedLoader {
  SeedLoader({
    required this.database,
    required this.bundle,
    required this.prefs,
  });

  final BibleDatabase database;
  final AssetBundle bundle;
  final SharedPreferences prefs;

  static const _seedPreferenceKey = 'bible_seed_version';
  static const _seedVersion = 'tb-csv-2';

  Future<void> ensureSeeded() async {
    final current = prefs.getString(_seedPreferenceKey);
    // If version matches, also verify data exists; reseed if empty.
    if (current == _seedVersion) {
      final booksRow = await database.customSelect('SELECT COUNT(*) AS c FROM books').getSingle();
      final versesRow = await database.customSelect('SELECT COUNT(*) AS c FROM verses').getSingle();
      final booksCount = (booksRow.data['c'] as int?) ?? 0;
      final versesCount = (versesRow.data['c'] as int?) ?? 0;
      if (booksCount > 0 && versesCount > 0) {
        return;
      }
    }
    // Use CSV dataset. If it fails to load, surface the error instead of silently
    // falling back so we don't appear partially seeded.
    await _seedFromCsv();
    await prefs.setString(_seedPreferenceKey, _seedVersion);
  }

  Future<void> _seedFromJson() async {
    final raw = await bundle.loadString('assets/data/bible_sample.json');
    final payload = jsonDecode(raw) as Map<String, dynamic>;
    final booksJson = (payload['books'] as List).cast<Map<String, dynamic>>();
    final versesJson = (payload['verses'] as List).cast<Map<String, dynamic>>();

    final bookEntries = booksJson
        .map(
          (book) => BooksCompanion(
            id: Value(book['id'] as int),
            code: Value(book['code'] as String),
            name: Value(book['name'] as String),
            chapters: Value(book['chapters'] as int),
          ),
        )
        .toList();

    final verseEntries = versesJson
        .map(
          (verse) => VersesCompanion.insert(
            bookId: verse['bookId'] as int,
            chapter: verse['chapter'] as int,
            verse: verse['verse'] as int,
            verseText: verse['text'] as String,
          ),
        )
        .toList();

    await database.transaction(() async {
      await database.bibleDao.insertBooks(bookEntries);
      await database.bibleDao.insertVerses(verseEntries);
      if (database.supportsFts) {
        for (final verse in versesJson) {
          await database.replaceVerseSearch(
            bookId: verse['bookId'] as int,
            chapter: verse['chapter'] as int,
            verse: verse['verse'] as int,
            content: verse['text'] as String,
          );
        }
      }
    });
  }

  Future<void> _seedFromCsv() async {
    final csvRaw = await bundle.loadString('assets/data/tb.csv');
    // Normalize line endings to be robust across platforms (web often uses \n)
    final normalized = csvRaw.replaceAll('\r\n', '\n');
    final rows = const CsvToListConverter(eol: '\n', shouldParseNumbers: false).convert(normalized);
    if (rows.isEmpty) return;

    // header mapping
    final header = rows.first.map((e) => e.toString().trim().toLowerCase()).toList(growable: false);
    final idxKitab = header.indexOf('kitab');
    final idxPasal = header.indexOf('pasal');
    final idxAyat = header.indexOf('ayat');
    final idxFirman = header.indexOf('firman');
    if ([idxKitab, idxPasal, idxAyat, idxFirman].any((i) => i < 0)) {
      throw Exception('tb.csv header missing required columns');
    }

    // Collect books and chapter counts
    final Map<String, int> chapterMax = {};
    final Set<String> encountered = {};
    for (var i = 1; i < rows.length; i++) {
      final row = rows[i];
      if (row.length <= idxFirman) continue;
      final code = (row[idxKitab] as String).trim();
      final chapter = int.tryParse(row[idxPasal].toString()) ?? 1;
      encountered.add(code);
      final existing = chapterMax[code] ?? 0;
      if (chapter > existing) chapterMax[code] = chapter;
    }

    final orderedCodes = _orderedCodes(encountered.toList());
    final Map<String, int> bookIdByCode = {};
    final List<BooksCompanion> bookEntries = [];
    var idCounter = 1;
    for (final code in orderedCodes) {
      final id = idCounter++;
      bookIdByCode[code] = id;
      bookEntries.add(BooksCompanion(
        id: Value(id),
        code: Value(code),
        name: Value(_codeToFullName[code] ?? code),
        chapters: Value(chapterMax[code] ?? 1),
      ));
    }

    // Build verse entries in chunks
    final List<VersesCompanion> buffer = [];
    Future<void> flush() async {
      if (buffer.isEmpty) return;
      await database.bibleDao.insertVerses(List.from(buffer));
      if (database.supportsFts) {
        for (final v in buffer) {
          await database.replaceVerseSearch(
            bookId: v.bookId.value,
            chapter: v.chapter.value,
            verse: v.verse.value,
            content: v.verseText.value,
          );
        }
      }
      buffer.clear();
    }

    await database.transaction(() async {
      await database.clearAll();
      await database.bibleDao.insertBooks(bookEntries);

      for (var i = 1; i < rows.length; i++) {
        final row = rows[i];
        if (row.length <= idxFirman) continue;
        final code = (row[idxKitab] as String).trim();
        final bookId = bookIdByCode[code];
        if (bookId == null) continue;
        final chapter = int.tryParse(row[idxPasal].toString()) ?? 1;
        final verse = int.tryParse(row[idxAyat].toString()) ?? 1;
        final text = (row[idxFirman] ?? '').toString();
        buffer.add(VersesCompanion.insert(
          bookId: bookId,
          chapter: chapter,
          verse: verse,
          verseText: text,
        ));
        if (buffer.length >= 800) {
          await flush();
        }
      }
      await flush();
    });
  }

  static List<String> _orderedCodes(List<String> codes) {
    final order = _canonicalOrder;
    final index = {for (var i = 0; i < order.length; i++) order[i]: i};
    codes.sort((a, b) => (index[a] ?? 999).compareTo(index[b] ?? 999));
    return codes;
  }

  static const List<String> _canonicalOrder = [
    'Kej','Kel','Im','Bil','Ul',
    'Yos','Hak','Rut','1Sam','2Sam','1Raj','2Raj','1Taw','2Taw',
    'Ezr','Neh','Est','Ayb','Mzm','Ams','Pkh','Kid',
    'Yes','Yer','Rat','Yeh','Dan','Hos','Yoel','Am','Ob','Yun','Mi','Nah','Hab','Zef','Hag','Za','Mal',
    'Mat','Mrk','Luk','Yoh','Kis','Rom','1Kor','2Kor','Gal','Ef','Flp','Kol','1Tes','2Tes','1Tim','2Tim','Tit','Flm','Ibr','Yak','1Ptr','2Ptr','1Yoh','2Yoh','3Yoh','Yud','Why'
  ];

  static const Map<String, String> _codeToFullName = {
    'Kej':'Kejadian','Kel':'Keluaran','Im':'Imamat','Bil':'Bilangan','Ul':'Ulangan',
    'Yos':'Yosua','Hak':'Hakim-hakim','Rut':'Rut','1Sam':'1 Samuel','2Sam':'2 Samuel',
    '1Raj':'1 Raja-raja','2Raj':'2 Raja-raja','1Taw':'1 Tawarikh','2Taw':'2 Tawarikh',
    'Ezr':'Ezra','Neh':'Nehemia','Est':'Ester','Ayb':'Ayub','Mzm':'Mazmur','Ams':'Amsal','Pkh':'Pengkhotbah','Kid':'Kidung Agung',
    'Yes':'Yesaya','Yer':'Yeremia','Rat':'Ratapan','Yeh':'Yehezkiel','Dan':'Daniel','Hos':'Hosea','Yoel':'Yoel','Am':'Amos','Ob':'Obaja','Yun':'Yunus','Mi':'Mikha','Nah':'Nahum','Hab':'Habakuk','Zef':'Zefanya','Hag':'Hagai','Za':'Zakharia','Mal':'Maleakhi',
    'Mat':'Matius','Mrk':'Markus','Luk':'Lukas','Yoh':'Yohanes','Kis':'Kisah Para Rasul','Rom':'Roma','1Kor':'1 Korintus','2Kor':'2 Korintus','Gal':'Galatia','Ef':'Efesus','Flp':'Filipi','Kol':'Kolose','1Tes':'1 Tesalonika','2Tes':'2 Tesalonika','1Tim':'1 Timotius','2Tim':'2 Timotius','Tit':'Titus','Flm':'Filemon','Ibr':'Ibrani','Yak':'Yakobus','1Ptr':'1 Petrus','2Ptr':'2 Petrus','1Yoh':'1 Yohanes','2Yoh':'2 Yohanes','3Yoh':'3 Yohanes','Yud':'Yudas','Why':'Wahyu'
  };
}



