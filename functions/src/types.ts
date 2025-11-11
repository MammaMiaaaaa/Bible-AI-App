export interface DevotionalPayload {
  verseRef: string;
  verseText: string;
}

export interface DevotionalDocument {
  verseRef: string;
  verseText: string;
  title: string;
  keyMessage: string;
  application: string;
  encouragement: string;
  prayer: string;
  createdAt: FirebaseFirestore.Timestamp;
}

