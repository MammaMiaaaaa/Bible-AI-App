# Bible AI App
Flutter application that delivers an offline-first Bible reader, verse search, AI-generated devotionals, and Firestore-backed reading plans. The project follows the [Bible App PRD](../Bible_App_PRD.md) as a learning-friendly, portfolio-ready build.

## Core Stack
- **Flutter 3.35** with Material 3 UI, `go_router`, and `hooks_riverpod`
- **Offline storage:** Drift (SQLite + FTS5) for books, verses, bookmarks, and cached reading-plan days
- **Firebase:** Auth (Google + anonymous), Firestore, Cloud Functions, Firebase Messaging
- **AI:** Gemini via Firebase Cloud Functions (`functions` directory)
- **Notifications:** `flutter_local_notifications` (06:00 WIB reminders) + FCM topic pushes

## Features
- Navigate TB Bible offline by Book → Chapter → Verse; copy/share/bookmark verses
- Full-text verse search (FTS5) with keyword matching
- AI devotional viewer with manual regenerate form + local reminder scheduling
- Reading plan generator (chapters-per-day) that syncs to Firestore and caches locally
- Settings page for auth management, reseeding local DB, and app metadata

## Project Layout
```
lib/
 ├─ app.dart / bootstrap.dart / main.dart
 ├─ core/         # router, theme, global widgets/providers
 ├─ data/
 │   ├─ local/    # Drift database + seed loader
 │   └─ repositories/
 ├─ features/     # reader, search, devotional, plans, settings
 └─ models/       # Freezed data classes (Devotional, ReadingPlan, …)
assets/
 └─ data/bible_sample.json   # starter TB verses/books
functions/
 └─ src/…        # Firebase Functions + Gemini prompt pipeline
```

## Getting Started
1. **Install tools**: Flutter 3.35+, Dart 3.9, Firebase CLI, Node 20 LTS.
2. **Flutter env**  
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Firebase config**
   - Run `firebase login` & `flutterfire configure` for your project.
   - Replace placeholders inside `lib/firebase_options.dart` or regenerate the file via `flutterfire configure`.
   - Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) per Firebase docs.
4. **Secrets & env**
   - Duplicate `.env.example` → `.env` (create one) for optional overrides.
   - Store Gemini API key in Firebase Secret Manager (`GEMINI_API_KEY`).
5. **Database seeding**
   - The bundled `assets/data/bible_sample.json` seeds Drift on first launch. Replace with a full TB dataset by keeping the same JSON shape (books + verses) if desired.

## Running
```bash
flutter run --dart-define=FIREBASE_PROJECT_ID=your-id \
  --dart-define=FIREBASE_ANDROID_API_KEY=... \
  --dart-define=FIREBASE_ANDROID_APP_ID=...
```
For convenience, export these in `.vscode/launch.json` or `.env` and load with `flutter_dotenv`.

### Web compatibility
- `flutter run -d chrome --web-port 3000` works by switching Drift to the browser `WebDatabase`.  
- FTS5 isn’t available in SQL.js, so verse search falls back to a `LIKE` query on verse text (slower and no highlighting). Native builds still use FTS5 for sub-300 ms search.

## Firebase Cloud Functions
- Source lives in `functions/` (TypeScript).
- `generateDailyDevotional` is scheduled by Cloud Scheduler (06:00 Asia/Jakarta) and callable from the app.
- Commands:
  ```bash
  cd functions
  npm install
  npm run lint
  npm run build
  firebase deploy --only functions
  ```

## Testing
- `flutter test` – widget/unit tests (DAO, reader UI, etc.).
- `dart run build_runner test` – ensures generated code up to date.
- Use Firebase emulators (`firebase emulators:start`) for integration tests (Auth, Firestore, Functions).

## Roadmap
- Expand TB dataset & add multi-translation support
- User highlights/notes synced to Firestore
- Offline Gemini Nano fallback for devotionals
- Dark/light theme switcher and typography customization

## Troubleshooting
- **Drift migrations:** run `dart run build_runner clean` if codegen fails.
- **Firebase auth loops:** delete the app, re-run to trigger anonymous bootstrap, or sign in via Settings.
- **Notifications on Android 13+:** ensure exact alarm permission & notification permission granted.

Enjoy building and iterating on your AI-powered Bible experience!
