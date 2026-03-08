# Sample Data for Firestore

This document contains sample data to populate your Firestore database for development and testing.

## 1. Daily Content Collection

### Document: daily_content/2026-03-02

```json
{
  "quote": "The greatest glory in living lies not in never falling, but in rising every time we fall.",
  "quoteAuthor": "Nelson Mandela",
  "mantra": "ॐ नमः शिवाय",
  "mantraTranslation": "Salutations to Shiva - the consciousness within all",
  "language": "en"
}
```

### Document: daily_content/2026-03-01

```json
{
  "quote": "The mind is everything. What you think, you become.",
  "quoteAuthor": "Buddha",
  "mantra": "ओम शांति शांति शांति",
  "mantraTranslation": "Om peace peace peace",
  "language": "en"
}
```

## 2. Kids Content Collection

### Document: kids_content/krishna_adventure_01

```json
{
  "title": "Krishna's Butter Adventure",
  "description": "A delightful animated story of young Krishna and his mischievous adventures with butter",
  "contentType": "video",
  "category": "god_story",
  "url": "https://example.com/videos/krishna_butter.mp4",
  "thumbnailUrl": "https://example.com/thumbnails/krishna_butter.jpg",
  "language": "en",
  "ageMin": 3,
  "ageMax": 12,
  "createdAt": "2026-02-01T00:00:00Z"
}
```

### Document: kids_content/ramayana_episode_01

```json
{
  "title": "Ram's Journey - The Beginning",
  "description": "The story of Ram's exile and his noble principles",
  "contentType": "video",
  "category": "god_story",
  "url": "https://example.com/videos/ram_journey_01.mp4",
  "thumbnailUrl": "https://example.com/thumbnails/ram_journey.jpg",
  "language": "en",
  "ageMin": 5,
  "ageMax": 14,
  "createdAt": "2026-02-05T00:00:00Z"
}
```

### Document: kids_content/hanuman_story_01

```json
{
  "title": "Hanuman's Courage",
  "description": "An inspiring tale of Hanuman's bravery and devotion",
  "contentType": "audio",
  "category": "god_story",
  "url": "https://example.com/audio/hanuman_story.mp3",
  "thumbnailUrl": "https://example.com/thumbnails/hanuman.jpg",
  "language": "en",
  "ageMin": 4,
  "ageMax": 16,
  "createdAt": "2026-02-10T00:00:00Z"
}
```

### Document: kids_content/ganesh_coloring_book

```json
{
  "title": "Ganesh Coloring Book",
  "description": "Beautiful digital coloring pages of Lord Ganesh",
  "contentType": "pdf",
  "category": "coloring_book",
  "url": "https://example.com/pdfs/ganesh_coloring.pdf",
  "thumbnailUrl": "https://example.com/thumbnails/ganesh_coloring.jpg",
  "language": "en",
  "ageMin": 3,
  "ageMax": 10,
  "createdAt": "2026-01-15T00:00:00Z"
}
```

## 3. Audio Content Collection

### Document: audio_content/om_mantra_meditation

```json
{
  "title": "Om Mantra - 108 Repetitions",
  "description": "Sacred Om meditation for inner peace and clarity",
  "category": "mantra",
  "url": "https://example.com/audio/om_108.mp3",
  "artist": "Spiritual Insights Studio",
  "durationSeconds": 1800,
  "language": "en",
  "thumbnailUrl": "https://example.com/thumbnails/om_mantra.jpg",
  "createdAt": "2026-01-10T00:00:00Z"
}
```

### Document: audio_content/gayatri_mantra

```json
{
  "title": "Gayatri Mantra",
  "description": "The most sacred mantra for spiritual awakening",
  "category": "mantra",
  "url": "https://example.com/audio/gayatri_mantra.mp3",
  "artist": "Vedic Chants",
  "durationSeconds": 420,
  "language": "en",
  "thumbnailUrl": "https://example.com/thumbnails/gayatri.jpg",
  "createdAt": "2026-01-12T00:00:00Z"
}
```

### Document: audio_content/bhajan_krishna

```json
{
  "title": "Banke Bihari Bhajan",
  "description": "A devotional song dedicated to Lord Krishna",
  "category": "bhajan",
  "url": "https://example.com/audio/banke_bihari.mp3",
  "artist": "Traditional Bhajans",
  "durationSeconds": 600,
  "language": "en",
  "thumbnailUrl": "https://example.com/thumbnails/bhajan_krishna.jpg",
  "createdAt": "2026-01-14T00:00:00Z"
}
```

### Document: audio_content/meditation_peace

```json
{
  "title": "Guided Meditation - Inner Peace",
  "description": "A 20-minute guided meditation for relaxation and peace",
  "category": "meditation",
  "url": "https://example.com/audio/meditation_peace.mp3",
  "artist": "Meditation Guide",
  "durationSeconds": 1200,
  "language": "en",
  "thumbnailUrl": "https://example.com/thumbnails/meditation.jpg",
  "createdAt": "2026-01-16T00:00:00Z"
}
```

## 4. Video Content Collection

### Document: video_content/bhagavad_gita_explained

```json
{
  "title": "Bhagavad Gita - Chapter 2 Explained",
  "description": "A summary of Krishna's teachings to Arjuna",
  "url": "https://example.com/videos/gita_ch2.mp4",
  "thumbnailUrl": "https://example.com/thumbnails/gita_ch2.jpg",
  "category": "spiritual",
  "durationSeconds": 900,
  "language": "en",
  "ageGroup": "adults",
  "createdAt": "2026-01-20T00:00:00Z"
}
```

### Document: video_content/krishna_lila_animated

```json
{
  "title": "Krishna's Leela - Animated",
  "description": "Animated stories of Krishna's divine play",
  "url": "https://example.com/videos/krishna_lila_animated.mp4",
  "thumbnailUrl": "https://example.com/thumbnails/krishna_lila.jpg",
  "category": "kids_story",
  "durationSeconds": 1200,
  "language": "en",
  "ageGroup": "kids",
  "createdAt": "2026-01-22T00:00:00Z"
}
```

### Document: video_content/holi_celebration

```json
{
  "title": "Holi - Festival of Colors",
  "description": "The story and significance of the Holi festival",
  "url": "https://example.com/videos/holi_celebration.mp4",
  "thumbnailUrl": "https://example.com/thumbnails/holi.jpg",
  "category": "festival",
  "durationSeconds": 600,
  "language": "en",
  "ageGroup": "all",
  "createdAt": "2026-01-25T00:00:00Z"
}
```

## 5. PDF Content Collection

### Document: pdf_content/bhagavad_gita_english

```json
{
  "title": "The Bhagavad Gita - English Translation",
  "description": "Complete translation of the Bhagavad Gita with commentary",
  "url": "https://example.com/pdfs/bhagavad_gita.pdf",
  "category": "book",
  "language": "en",
  "pageCount": 350,
  "author": "Swami Prabhupada",
  "thumbnailUrl": "https://example.com/thumbnails/gita_book.jpg",
  "createdAt": "2026-01-18T00:00:00Z"
}
```

### Document: pdf_content/yoga_simple_guide

```json
{
  "title": "Yoga - A Simple Guide",
  "description": "Easy-to-follow yoga poses for beginners",
  "url": "https://example.com/pdfs/yoga_guide.pdf",
  "category": "guide",
  "language": "en",
  "pageCount": 120,
  "author": "Yoga Masters",
  "thumbnailUrl": "https://example.com/thumbnails/yoga_guide.jpg",
  "createdAt": "2026-01-21T00:00:00Z"
}
```

### Document: pdf_content/kids_moral_stories

```json
{
  "title": "Moral Stories - Kid's Edition",
  "description": "10 beautiful moral stories for children",
  "url": "https://example.com/pdfs/moral_stories_kids.pdf",
  "category": "moral_stories",
  "language": "en",
  "pageCount": 80,
  "author": "Spiritual Insights",
  "thumbnailUrl": "https://example.com/thumbnails/moral_stories.jpg",
  "createdAt": "2026-01-23T00:00:00Z"
}
```

## 6. User Collection

### Document: users/{userId}

```json
{
  "language": "en",
  "ageGroup": "adults",
  "createdAt": "2026-02-15T10:30:00Z",
  "updatedAt": "2026-02-20T14:45:00Z"
}
```

## 7. Mala Sessions Collection

### Document: mala_sessions/{userId}_2026-03-02

```json
{
  "userId": "user123",
  "dailyCount": 45,
  "totalCount": 2350,
  "date": "2026-03-02",
  "lastUpdated": "2026-03-02T15:30:00Z"
}
```

## How to Add This Data

### Option 1: Using Firebase Console
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. Go to **Firestore Database**
4. Click **+ Start collection**
5. Create each collection and add documents manually

### Option 2: Using Firebase Admin SDK
```python
# Python example (requires firebase-admin)
import firebase_admin
from firebase_admin import credentials
from firebase_admin import firestore

# Initialize Firebase
cred = credentials.Certificate('path/to/serviceAccountKey.json')
firebase_admin.initialize_app(cred)
db = firestore.client()

# Add daily content
db.collection('daily_content').document('2026-03-02').set({
    'quote': 'The greatest glory in living...',
    'quoteAuthor': 'Nelson Mandela',
    'mantra': 'ॐ नमः शिवाय',
    'mantraTranslation': 'Salutations to Shiva',
    'language': 'en'
})
```

### Option 3: Using Cloud Firestore Emulator
```bash
firebase emulators:start
# Use the emulator UI to add data locally for testing
```

## Notes

- URLs are placeholders - replace with actual media hosting URLs
- Timestamps should be in ISO 8601 format
- Language codes follow BCP 47 standard (en, hi, mr)
- Age groups: kids (3-12), youth (13-18), adults (19-64), elders (65+)
- Test with different languages and age groups
- Monitor Firestore reads/writes in console

## For Development

Use the Firebase Emulator Suite for local testing:

```bash
# Start emulator
firebase emulators:start

# Connect app by modifying main.dart
// Set useEmulator for Firestore and Auth
FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
```

This prevents costs during development!
