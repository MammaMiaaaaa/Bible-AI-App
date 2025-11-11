import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/providers/app_providers.dart';
import 'data/local/bible_database.dart';
import 'data/local/seed_loader.dart';
import 'firebase_options.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    await dotenv.load(fileName: '.env', isOptional: true);
  }

  var firebaseReady = false;
  try {
    await (() { final o = DefaultFirebaseOptions.currentPlatform; if (kIsWeb && ((o.apiKey == "REPLACE_ME" || o.projectId == "REPLACE_ME" || (o.apiKey ?? "").isEmpty || (o.projectId ?? "").isEmpty))) { throw Exception("Skip Firebase on web: placeholder config"); } return Firebase.initializeApp(options: o); })();
    firebaseReady = true;
  } catch (err, stack) {
    debugPrint('Firebase initialization skipped: $err');
    debugPrintStack(stackTrace: stack);
  }

  if (firebaseReady) {
    final auth = FirebaseAuth.instance;
    try {
      if (auth.currentUser == null) {
        await auth.signInAnonymously();
      }
    } on FirebaseAuthException catch (err, stack) {
      debugPrint('Firebase Auth unavailable: ${err.message}');
      debugPrintStack(stackTrace: stack);
    }
  }

  final prefs = await SharedPreferences.getInstance();
  final db = constructBibleDatabase();
  final seedLoader = SeedLoader(
    database: db,
    bundle: rootBundle,
    prefs: prefs,
  );
  await seedLoader.ensureSeeded();

  final container = ProviderContainer(overrides: [
    sharedPreferencesProvider.overrideWithValue(prefs),
    bibleDatabaseProvider.overrideWithValue(db),
    seedLoaderProvider.overrideWithValue(seedLoader),
  ]);

  FlutterError.onError = (details) {
    Zone.current.handleUncaughtError(details.exception, details.stack ?? StackTrace.current);
  };

  runApp(UncontrolledProviderScope(
    container: container,
    child: const BibleApp(),
  ));
}


