import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart' as drift;
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../../models/reading_plan.dart';
import '../local/bible_database.dart';

class ReadingPlanRepository {
  ReadingPlanRepository({
    required FirebaseFirestore firestore,
    required ReadingPlanDao readingPlanDao,
    required BibleDao bibleDao,
  })  : _firestore = firestore,
        _readingPlanDao = readingPlanDao,
        _bibleDao = bibleDao;

  final FirebaseFirestore _firestore;
  final ReadingPlanDao _readingPlanDao;
  final BibleDao _bibleDao;
  final _uuid = const Uuid();

  Future<String> createPerDayPlan({
    required String uid,
    required int chaptersPerDay,
    required DateTime startDate,
  }) async {
    final planId = _uuid.v4();
    final chapters = await _flattenedChapters();
    final chunks = <List<String>>[];

    for (var i = 0; i < chapters.length; i += chaptersPerDay) {
      final end = (i + chaptersPerDay) > chapters.length ? chapters.length : (i + chaptersPerDay);
      chunks.add(chapters.sublist(i, end));
    }

    final planDoc = _firestore.collection('users').doc(uid).collection('plans').doc(planId);

    await planDoc.set({
      'mode': ReadingPlanMode.perDay.name,
      'perDay': chaptersPerDay,
      'startDate': Timestamp.fromDate(startDate),
      'createdAt': FieldValue.serverTimestamp(),
      'totalChapters': chapters.length,
    });

    var cursorDate = startDate;
    for (final chunk in chunks) {
      await planDoc.collection('days').doc(_formatDate(cursorDate)).set({
        'chapters': chunk,
        'done': false,
      });
      await _readingPlanDao.upsertDay(
        ReadingPlanCacheCompanion.insert(
          planId: planId,
          date: _formatDate(cursorDate),
          chapters: jsonEncode(chunk),
        ),
      );
      cursorDate = cursorDate.add(const Duration(days: 1));
    }

    return planId;
  }

  Stream<List<ReadingPlanDay>> watchPlan({
    required String uid,
    required String planId,
  }) {
    final controller = StreamController<List<ReadingPlanDay>>();
    final subscription = _firestore
        .collection('users')
        .doc(uid)
        .collection('plans')
        .doc(planId)
        .collection('days')
        .orderBy(FieldPath.documentId)
        .snapshots()
        .listen((snapshot) async {
      final days = snapshot.docs
          .map(
            (doc) => ReadingPlanDay(
              date: doc.id,
              chapters: List<String>.from(doc['chapters'] as List),
              done: doc['done'] as bool,
            ),
          )
          .toList();
      controller.add(days);

      for (final day in days) {
        await _readingPlanDao.upsertDay(
          ReadingPlanCacheCompanion(
            planId: drift.Value(planId),
            date: drift.Value(day.date),
            chapters: drift.Value(jsonEncode(day.chapters)),
            done: drift.Value(day.done),
          ),
        );
      }
    });

    controller.onCancel = () {
      subscription.cancel();
      controller.close();
    };
    return controller.stream;
  }

  Future<void> toggleDay({
    required String uid,
    required String planId,
    required ReadingPlanDay day,
  }) async {
    final newValue = !day.done;
    await _firestore
        .collection('users')
        .doc(uid)
        .collection('plans')
        .doc(planId)
        .collection('days')
        .doc(day.date)
        .update({'done': newValue});

    await _readingPlanDao.markDay(planId, day.date, newValue);
  }

  Future<List<String>> _flattenedChapters() async {
    final books = await _bibleDao.getBooks();
    final result = <String>[];
    for (final book in books) {
      for (var chapter = 1; chapter <= book.chapters; chapter++) {
        result.add('${book.code}.$chapter');
      }
    }
    return result;
  }

  String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);
}
