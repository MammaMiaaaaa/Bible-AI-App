import { onCall } from 'firebase-functions/v2/https';
import { onSchedule } from 'firebase-functions/v2/scheduler';
import * as logger from 'firebase-functions/logger';
import * as admin from 'firebase-admin';

import { callGemini } from './gemini.js';
import { DevotionalPayload } from './types.js';

admin.initializeApp();

const firestore = admin.firestore();
const messaging = admin.messaging();

const DEFAULT_VERSE: DevotionalPayload = {
  verseRef: 'Mazmur 23:1',
  verseText: 'TUHAN adalah gembalaku, takkan kekurangan aku.',
};

export const generateDailyDevotional = onSchedule(
  {
    schedule: '0 6 * * *',
    timeZone: 'Asia/Jakarta',
    memory: '512MiB',
    maxInstances: 1,
    // Load secret at runtime so process.env.GEMINI_API_KEY is available
    secrets: ['GEMINI_API_KEY'],
  },
  async () => {
    const verse = await resolveVerseOfTheDay();
    await generateAndPersistDevotional(verse);
  },
);

export const regenerateDevotional = onCall(
  {
    cors: true,
    maxInstances: 5,
    // Ensure callable also has access to the secret
    secrets: ['GEMINI_API_KEY'],
  },
  async (request) => {
    const verseRef = request.data?.verseRef as string | undefined;
    const verseText = request.data?.verseText as string | undefined;
    if (!verseRef || !verseText) {
      throw new Error('Missing verseRef or verseText');
    }
    await generateAndPersistDevotional({ verseRef, verseText });
    return { status: 'ok' };
  },
);

async function resolveVerseOfTheDay(): Promise<DevotionalPayload> {
  const doc = await firestore.doc('config/devotional').get();
  if (doc.exists) {
    const data = doc.data() as { verseRef?: string; verseText?: string } | undefined;
    if (data?.verseRef && data?.verseText) {
      return { verseRef: data.verseRef, verseText: data.verseText };
    }
  }
  return DEFAULT_VERSE;
}

async function generateAndPersistDevotional(payload: DevotionalPayload) {
  logger.info('Generating devotional', payload);
  const devotional = await callGemini(payload);
  const docId = docIdForDate(new Date());
  await firestore.collection('devotionals').doc(docId).set(
    {
      verseRef: payload.verseRef,
      verseText: payload.verseText,
      ...devotional,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    },
    { merge: true },
  );

  await messaging.send({
    topic: 'devotional',
    notification: {
      title: devotional.title,
      body: devotional.encouragement,
    },
    data: {
      docId,
    },
  });
}

function docIdForDate(date: Date): string {
  return date.toISOString().split('T')[0]!;
}
