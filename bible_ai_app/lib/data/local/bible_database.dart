import 'package:drift/drift.dart';

import 'database_connection.dart';

part 'bible_database.g.dart';

class Books extends Table {
  IntColumn get id => integer()();
  TextColumn get code => text()();
  TextColumn get name => text()();
  IntColumn get chapters => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Verses extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get bookId => integer().references(Books, #id)();
  IntColumn get chapter => integer()();
  IntColumn get verse => integer()();
  TextColumn get verseText => text().named('text')();
}

class Bookmarks extends Table {
  IntColumn get verseId => integer().references(Verses, #id)();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {verseId};
}

class ReadingPlanCache extends Table {
  TextColumn get planId => text()();
  TextColumn get date => text()(); // YYYY-MM-DD
  TextColumn get chapters => text()(); // JSON encoded list
  BoolColumn get done => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {planId, date};
}

class SyncStates extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

BibleDatabase constructBibleDatabase() {
  final executor = openDriftExecutor();
  return BibleDatabase(executor, supportsFts: driftSupportsFts);
}

@DriftDatabase(
  tables: [Books, Verses, Bookmarks, ReadingPlanCache, SyncStates],
  daos: [BibleDao, ReadingPlanDao],
)
class BibleDatabase extends _$BibleDatabase {
  BibleDatabase(QueryExecutor executor, {required this.supportsFts}) : super(executor);

  final bool supportsFts;

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          if (supportsFts) {
            await customStatement(
              'CREATE VIRTUAL TABLE IF NOT EXISTS verse_search USING fts5(content, book_id, chapter, verse, text=\'content\', tokenize = \'unicode61\');',
            );
          }
        },
      );

  Future<void> clearAll() async {
    await transaction(() async {
      await delete(bookmarks).go();
      await delete(verses).go();
      await delete(books).go();
      await delete(readingPlanCache).go();
      await delete(syncStates).go();
      if (supportsFts) {
        await customStatement('DELETE FROM verse_search;');
      }
    });
  }

  Future<void> replaceVerseSearch({
    required int bookId,
    required int chapter,
    required int verse,
    required String content,
  }) async {
    if (!supportsFts) return;
    await customStatement(
      'INSERT INTO verse_search (rowid, content, book_id, chapter, verse) VALUES (?, ?, ?, ?, ?);',
      [
        '$bookId-$chapter-$verse'.hashCode,
        content,
        bookId,
        chapter,
        verse,
      ],
    );
  }
}

@DriftAccessor(tables: [Books, Verses, Bookmarks])
class BibleDao extends DatabaseAccessor<BibleDatabase> with _$BibleDaoMixin {
  BibleDao(BibleDatabase db) : super(db);

  Future<List<Book>> getBooks() => select(books).get();

  Stream<List<VerseDetail>> watchChapter(int bookId, int chapter) {
    final query = (select(verses)
          ..where((tbl) => tbl.bookId.equals(bookId) & tbl.chapter.equals(chapter))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.verse)]))
        .join([
      leftOuterJoin(bookmarks, bookmarks.verseId.equalsExp(verses.id)),
    ]);

    return query.watch().map((rows) {
      return rows
          .map(
            (row) => VerseDetail(
              verse: row.readTable(verses),
              bookmarked: row.readTableOrNull(bookmarks) != null,
            ),
          )
          .toList();
    });
  }

  Future<List<Map<String, dynamic>>> searchVerses(String query) async {
    if (db.supportsFts) {
      final results = await customSelect(
        '''
        SELECT verses.*, books.name AS book_name
        FROM verse_search
        JOIN verses ON verse_search.book_id = verses.book_id
          AND verse_search.chapter = verses.chapter
          AND verse_search.verse = verses.verse
        JOIN books ON books.id = verses.book_id
        WHERE verse_search MATCH ?
        ORDER BY verses.book_id, verses.chapter, verses.verse
        LIMIT 50
        ''',
        variables: [Variable(query)],
      ).get();
      return results.map((row) => row.data).toList();
    }

    final likeQuery = '%${query.replaceAll('%', r'\%')}%';
    final rows = await (select(verses)
          ..where((tbl) => tbl.verseText.like(likeQuery))
          ..limit(50))
        .join([
      innerJoin(books, books.id.equalsExp(verses.bookId)),
    ]).get();

    return rows
        .map((row) {
          final verse = row.readTable(verses);
          final book = row.readTable(books);
          return {
            'id': verse.id,
            'book_id': verse.bookId,
            'book_name': book.name,
            'chapter': verse.chapter,
            'verse': verse.verse,
            'text': verse.verseText,
          };
        })
        .toList();
  }

  Future<void> insertBooks(List<BooksCompanion> entries) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(books, entries);
    });
  }

  Future<void> insertVerses(List<VersesCompanion> entries) async {
    const chunkSize = 400;
    for (var i = 0; i < entries.length; i += chunkSize) {
      final chunk = entries.skip(i).take(chunkSize).toList();
      await batch((batch) {
        batch.insertAllOnConflictUpdate(verses, chunk);
      });
    }
  }

  Future<void> toggleBookmark(int verseId, {String? note}) async {
    final existing = await (select(bookmarks)..where((tbl) => tbl.verseId.equals(verseId))).getSingleOrNull();
    if (existing == null) {
      await into(bookmarks).insert(BookmarksCompanion.insert(
        verseId: Value(verseId),
        note: Value(note),
      ));
    } else {
      await (delete(bookmarks)..where((tbl) => tbl.verseId.equals(verseId))).go();
    }
  }
}

@DriftAccessor(tables: [ReadingPlanCache])
class ReadingPlanDao extends DatabaseAccessor<BibleDatabase> with _$ReadingPlanDaoMixin {
  ReadingPlanDao(BibleDatabase db) : super(db);

  Future<void> upsertDay(ReadingPlanCacheCompanion companion) => into(readingPlanCache).insertOnConflictUpdate(companion);

  Stream<List<ReadingPlanCacheData>> watchPlan(String planId) {
    final query = (select(readingPlanCache)..where((tbl) => tbl.planId.equals(planId))..orderBy([(tbl) => OrderingTerm.asc(tbl.date)]));
    return query.watch();
  }

  Future<int> markDay(String planId, String date, bool done) {
    return (update(readingPlanCache)
          ..where(
            (tbl) => tbl.planId.equals(planId) & tbl.date.equals(date),
          ))
        .write(ReadingPlanCacheCompanion(done: Value(done)));
  }
}

class VerseDetail {
  VerseDetail({
    required this.verse,
    required this.bookmarked,
  });

  final Verse verse;
  final bool bookmarked;
}
