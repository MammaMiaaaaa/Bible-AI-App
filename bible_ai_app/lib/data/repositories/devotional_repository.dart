import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:intl/intl.dart';

import '../../models/devotional.dart';

class DevotionalRepository {
  DevotionalRepository({
    required FirebaseFirestore firestore,
    required FirebaseFunctions functions,
  })  : _firestore = firestore,
        _functions = functions;

  final FirebaseFirestore _firestore;
  final FirebaseFunctions _functions;

  Stream<DevotionalEntry?> watchToday() {
    final docId = _docIdForDate(_nowWib());
    return _firestore.collection('devotionals').doc(docId).snapshots().map((snapshot) {
      if (!snapshot.exists) return null;
      final data = snapshot.data() ?? <String, dynamic>{};
      final timestamp = data['createdAt'] as Timestamp?;
      return DevotionalEntry.fromJson({
        'id': snapshot.id,
        ...data,
        if (timestamp != null) 'createdAt': timestamp.toDate().toIso8601String(),
      });
    });
  }

  Future<void> triggerGeneration({
    required String verseRef,
    required String verseText,
  }) async {
    // Match callable name defined in Cloud Functions (functions/src/index.ts: regenerateDevotional)
    await _functions.httpsCallable('regenerateDevotional').call({
      'verseRef': verseRef,
      'verseText': verseText,
    });
  }

  DateTime _nowWib() {
    final nowUtc = DateTime.now().toUtc();
    return nowUtc.add(const Duration(hours: 7));
  }

  String _docIdForDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);
}
