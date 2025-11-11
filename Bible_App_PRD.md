
# Product Requirements Document (PRD)

## Bible App with AI Daily Devotions
**Platform:** Flutter (Mobile)  
**Backend:** Firebase + Cloud Functions (Node.js) + Gemini API  
**Purpose:** Learning and portfolio project for full-stack development.

---

## 1. Overview
This project aims to create a Bible reading and study mobile application allowing users to read Bible verses, search verses offline, receive AI-generated daily devotionals, and create personalized Bible reading plans. It is designed for learning and experimentation, not for public release.

### Vision
To create a modern, offline-first, and intelligent Bible app that enhances users’ spiritual growth through daily engagement and contextual reflections.

### Target Audience
- Individuals seeking daily spiritual engagement.
- Students or developers learning AI-powered content generation.

---

## 2. Key Features

| # | Feature | Description | Offline | Tech Stack |
|---|----------|--------------|----------|-------------|
| 1 | Bible Reader | Navigate by Book → Chapter → Verse to read and copy verses. | ✅ | Drift (SQLite), Riverpod |
| 2 | Verse Search | Search verses by keywords or phrases. | ✅ | SQLite FTS5 |
| 3 | AI Devotionals | AI generates daily reflections based on verses. | ❌ | Firebase Functions + Gemini |
| 4 | Reading Plan | Create daily reading goals or duration plans. | ❌ | Firestore + Local Notifications |
| 5 | Notifications | Daily reminder for devotional or reading. | ⚙️ | FCM + Local Notifications |
| 6 | Authentication | Google Sign-In + Anonymous fallback. | ⚙️ | Firebase Auth |

---

## 3. Functional Requirements

### Bible Reader
- Select **Book → Chapter → Verse** and read offline.
- Navigate between chapters, copy, share, and bookmark verses.
- Offline access with local SQLite (Drift) database using TB translation.

### Verse Search
- Full-text search (FTS5) with keyword highlighting and filtering.
- 300ms average search latency target.

### AI Devotionals
- Generated at **06:00 WIB daily** via Gemini API.
- Output includes: Title, Key Message, Application, Encouragement, and Prayer.
- Stored in Firestore as `/devotionals/YYYY-MM-DD.json`.

### Reading Plan
- Modes: **Duration-based** or **Chapters per day**.
- Synced with Firestore and tracked locally.
- Local notifications remind users at 06:00 WIB.

### Authentication
- Firebase Auth with **Google Sign-In** and **Anonymous** options.
- Secure data access by user UID.

### Notifications
- Local notifications for reading reminders.
- Push notifications (FCM) for devotionals.

---

## 4. System Architecture

### Frontend (Flutter)
- Riverpod, GoRouter, Drift, Dio/Retrofit.
- Offline database for reading & search.
- Firebase integrations (Auth, Messaging).

### Backend (Firebase Cloud Functions)
- Node.js (TypeScript) Functions.
- Gemini API for LLM-based devotional generation.
- Firestore for data persistence.
- Cloud Scheduler for daily triggers.

### Data Flow Example (Devotional)
```
06:00 WIB → Cloud Scheduler → Cloud Function → Gemini API → Firestore → Push Notification → App fetches devotional.
```

---

## 5. Data Models

### Local Database (Drift)
**books**
| Field | Type | Description |
|--------|------|-------------|
| id | int | Primary key |
| code | text | Book code (e.g. GEN) |
| name | text | Full book name |
| chapters | int | Chapter count |

**verses**
| Field | Type | Description |
|--------|------|-------------|
| id | int | Primary key |
| bookId | int | Foreign key to books |
| chapter | int | Chapter number |
| verse | int | Verse number |
| text | text | Verse content |

### Firestore
**users/{uid}/plans/{planId}**
```json
{
  "startDate": "2025-11-01",
  "mode": "perDay",
  "perDay": 3,
  "createdAt": 1731052800
}
```

**users/{uid}/plans/{planId}/days/{YYYY-MM-DD}**
```json
{
  "chapters": ["MAT.5", "MAT.6", "MAT.7"],
  "done": false
}
```

**devotionals/{YYYY-MM-DD}**
```json
{
  "verseRef": "Psalm 23:1",
  "verseText": "The Lord is my shepherd; I shall not want.",
  "title": "The Lord Who Provides",
  "keyMessage": "...",
  "application": "...",
  "encouragement": "...",
  "prayer": "Lord, guide me today..."
}
```

---

## 6. AI Prompt (Gemini)

```
System: You are a Christian writing assistant. Write warm, empathetic, and grounded devotionals.

User: Generate a devotional in Indonesian for the verse below.
Verse: {verseRef}
Text: {verseText}

Guidelines:
- Title: short and meaningful.
- Key Message: 1 paragraph of context.
- Application: 1–2 paragraphs of real-life examples.
- Encouragement: one uplifting sentence.
- Prayer: ≤40 words.
Tone: humble, clear, non-judgmental.
Output JSON keys: title, keyMessage, application, encouragement, prayer.
```

---

## 7. Security Considerations
- Firebase Auth for all user operations.  
- Users can only read/write their own data.  
- Gemini API key stored in Firebase Secret Manager.  
- No personal data sent to the AI model.  
- TB translation used for educational purposes only.

---

## 8. Testing Plan
| Test Type | Focus |
|------------|--------|
| Unit | Verse search DAO, plan generator |
| Widget | Reader screen, devotional UI |
| Integration | Firebase Auth, Functions |
| Performance | Search < 300ms |
| E2E | Create → Read → Notify → Progress |

---

## 9. Development Timeline

| Week | Deliverable |
|------|--------------|
| 1 | Bible Reader + Offline Search |
| 2 | Reading Plan + Notifications |
| 3 | Cloud Functions + Gemini Integration |
| 4 | Auth + UI/UX Polish |

---

## 10. Success Metrics
- Offline search latency ≤ 300 ms  
- Devotional generated daily (100% uptime)  
- Notification triggered at 06:00 WIB  
- Stable Firebase Auth and Firestore sync  
- Zero crashes in offline mode

---

## 11. Future Enhancements
- Multi-translation support (WEB, NIV).  
- User notes & highlights.  
- Community devotional sharing.  
- Offline on-device LLM (future Gemini Nano).  
- Dark mode and UI themes.
