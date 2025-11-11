import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/local/bible_database.dart';
import '../../data/local/seed_loader.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences not initialized');
});

final bibleDatabaseProvider = Provider<BibleDatabase>((ref) {
  throw UnimplementedError('BibleDatabase not initialized');
});

final seedLoaderProvider = Provider<SeedLoader>((ref) {
  final db = ref.watch(bibleDatabaseProvider);
  final prefs = ref.watch(sharedPreferencesProvider);
  return SeedLoader(database: db, bundle: rootBundle, prefs: prefs);
});

