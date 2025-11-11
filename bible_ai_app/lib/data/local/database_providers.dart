import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers/app_providers.dart';
import 'bible_database.dart';

final bibleDaoProvider = Provider<BibleDao>((ref) {
  final db = ref.watch(bibleDatabaseProvider);
  return db.bibleDao;
});

final readingPlanDaoProvider = Provider<ReadingPlanDao>((ref) {
  final db = ref.watch(bibleDatabaseProvider);
  return db.readingPlanDao;
});

