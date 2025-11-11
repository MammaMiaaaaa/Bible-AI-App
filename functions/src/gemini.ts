import axios from 'axios';

import { DevotionalPayload } from './types.js';

export interface DevotionalResponse {
  title: string;
  keyMessage: string;
  application: string;
  encouragement: string;
  prayer: string;
}

const MODEL = 'gemini-1.5-flash';
const promptTemplate = `System: You are a Christian writing assistant. Write warm, empathetic, grounded devotionals.
User: Generate a devotional in Indonesian for the verse below.
Verse: {verseRef}
Text: {verseText}

Guidelines:
- Title: short and meaningful.
- Key Message: 1 paragraph of context.
- Application: 1-2 paragraphs of real-life examples.
- Encouragement: one uplifting sentence.
- Prayer: <= 40 words.
Tone: humble, clear, non-judgmental.
Output JSON keys: title, keyMessage, application, encouragement, prayer.`;

export async function callGemini(payload: DevotionalPayload): Promise<DevotionalResponse> {
  const apiKey = process.env.GEMINI_API_KEY;
  if (!apiKey) {
    throw new Error('Missing GEMINI_API_KEY environment variable');
  }

  const prompt = promptTemplate.replace('{verseRef}', payload.verseRef).replace('{verseText}', payload.verseText);

  const { data } = await axios.post(
    `https://generativelanguage.googleapis.com/v1beta/models/${MODEL}:generateContent?key=${apiKey}`,
    {
      contents: [
        {
          role: 'user',
          parts: [{ text: prompt }],
        },
      ],
      generationConfig: {
        temperature: 0.7,
        maxOutputTokens: 512,
      },
    },
  );

  const raw = data?.candidates?.[0]?.content?.parts?.[0]?.text;
  if (!raw) {
    throw new Error('Gemini response malformed');
  }
  return JSON.parse(raw) as DevotionalResponse;
}

