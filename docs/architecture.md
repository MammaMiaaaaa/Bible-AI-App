# Bible AI App – Solution Architecture

## Overview
Flutter mobile client backed by Firebase services and Gemini-powered Cloud Functions. Offline-first Bible experience powered by Drift (SQLite) with local search, reading features, and Riverpod-driven state.

## Layers
1. **Presentation (Flutter)**  
   - `GoRouter` for navigation (`/`, `/search`, `/devotional`, `/plans`, `/settings`).  
   - Feature-first widgets using Riverpod providers for state and async flows.  
   - Reusable design system components (`AppScaffold`, `BibleVerseCard`, etc.).

2. **Application / Domain**  
   - Service classes (e.g., `BibleRepository`, `DevotionalRepository`, `ReadingPlanService`).  
   - Providers combine local cache (Drift) + remote (Firestore / Functions).  
   - Commands (write) separated from queries (read) for clarity.

3. **Data**  
   - **Local:** Drift database with `books`, `verses`, `bookmarks`, `fts_verses` (FTS5 virtual table), `reading_plan_cache`. Seeded from bundled JSON/SQL asset on first launch.  
   - **Remote:** Firebase Auth for identity, Firestore for plans and devotionals, Firebase Functions for AI generation, FCM for push, Firebase Storage for optional assets.  
   - **Integrations:** Cloud Functions call Gemini API. App uses Dio client for REST calls (trigger/manual generation).

4. **Notifications**  
   - `flutter_local_notifications` + `timezone` for on-device 06:00 WIB reminders (adjusted via `Asia/Jakarta`).  
   - `firebase_messaging` background handler to surface devotional pushes.

## Data Flow (Devotional)
1. Cloud Scheduler (06:00 WIB) -> HTTPS Callable `generateDailyDevotional`.  
2. Function fetches daily verse (configured) -> Gemini API -> persists to `devotionals/YYYY-MM-DD`.  
3. Firestore trigger -> send FCM topic `devotional`.  
4. App listens to Firestore doc + subscribes to topic; caches latest devotional locally for offline read.

## Security / Config
- Firebase Auth (Google Sign-In + anonymous).  
- Firestore & Functions restricted per `uid`.  
- Gemini key stored in Secret Manager, accessed via `@google-cloud/secret-manager`.  
- App uses `flutter_dotenv` for non-Firebase secrets (e.g., fallback API base).

## Testing
- Unit tests cover Drift DAOs, reading plan logic, devotional parsing.  
- Widget tests for Reader and Devotional detail.  
- Integration tests for Auth + Firestore emulator + Functions (via `firebase emulators`).  
- Performance tests for verse search (target < 300ms per query).

