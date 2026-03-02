# Firebase Setup Guide - Spiritual Insights

## Prerequisites
- Firebase Account: https://firebase.google.com
- Flutter installed and configured
- Android/iOS development environment ready

## Step 1: Create Firebase Project

1. Go to Firebase Console: https://console.firebase.google.com
2. Click "Create Project"
3. Name: `Spiritual Insights`
4. Choose your location
5. Enable Google Analytics (optional)

## Step 2: Set Up Authentication

1. In Firebase Console, go to **Authentication**
2. Click **Get Started**
3. Enable these sign-in methods:
   - **Anonymous** (for guest access)
   - **Email/Password** (for user accounts)

## Step 3: Set Up Firestore Database

1. Go to **Firestore Database**
2. Click **Create Database**
3. Choose region (closest to your users)
4. **Important**: Select "Start in Test Mode" for development
   - Replace with production rules from `firestore.rules` before launch

## Step 4: Create Firestore Collections

Initialize these collections with sample data:

### 1. `daily_content` collection
Document ID: `2026-03-02` (YYYY-MM-DD format)
```json
{
  "quote": "The greatest glory in living lies not in never falling, but in rising every time we fall.",
  "quoteAuthor": "Nelson Mandela",
  "mantra": "ओम नमः शिवाय",
  "mantraTranslation": "Salutations to Shiva",
  "language": "en"
}
```

### 2. `kids_content` collection
```json
{
  "title": "Krishna's Adventure",
  "description": "An animated story of young Krishna",
  "contentType": "video",
  "category": "god_story",
  "url": "https://example.com/krishna.mp4",
  "thumbnailUrl": "https://example.com/krishna.jpg",
  "language": "en",
  "ageMin": 3,
  "ageMax": 12,
  "createdAt": "2026-03-02T00:00:00Z"
}
```

### 3. `audio_content` collection
```json
{
  "title": "Om Mantra",
  "description": "Sacred Om meditation",
  "category": "mantra",
  "url": "https://example.com/om.mp3",
  "artist": "Spiritual Insights",
  "durationSeconds": 600,
  "language": "en",
  "thumbnailUrl": "https://example.com/om.jpg",
  "createdAt": "2026-03-02T00:00:00Z"
}
```

### 4. `video_content` collection
```json
{
  "title": "Bhagavad Gita Explained",
  "description": "Short explanation of Gita verses",
  "url": "https://example.com/gita.mp4",
  "thumbnailUrl": "https://example.com/gita.jpg",
  "category": "spiritual",
  "durationSeconds": 900,
  "language": "en",
  "ageGroup": "adults",
  "createdAt": "2026-03-02T00:00:00Z"
}
```

### 5. `pdf_content` collection
```json
{
  "title": "Spiritual Coloring Book",
  "description": "Divine mandalas to color",
  "url": "https://example.com/coloring.pdf",
  "category": "coloring",
  "language": "en",
  "pageCount": 50,
  "author": "Spiritual Insights",
  "thumbnailUrl": "https://example.com/coloring.jpg",
  "createdAt": "2026-03-02T00:00:00Z"
}
```

## Step 5: Configure Flutter App

1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Configure your apps:
   ```bash
   flutterfire configure
   ```
   This will:
   - Auto-detect your platform (iOS/Android)
   - Create `firebase_options.dart` with credentials
   - Update `pubspec.yaml`

3. Update `firebase_options.dart` with your Firebase credentials

## Step 6: Deploy Security Rules

1. Install Firebase CLI: https://firebase.google.com/docs/cli
2. Login:
   ```bash
   firebase login
   ```
3. Deploy rules:
   ```bash
   firebase deploy --only firestore:rules
   ```

## Step 7: Enable Storage (Optional, for file hosting)

1. Go to **Cloud Storage**
2. Create a bucket
3. Upload your audio/video/PDF files

## Firestore Collection Structure

```
users/
  {userId}
    - language: string
    - ageGroup: string
    - createdAt: timestamp
    - updatedAt: timestamp

daily_content/
  {date}
    - quote: string
    - quoteAuthor: string
    - mantra: string
    - mantraTranslation: string
    - language: string

mala_sessions/
  {userId}_{date}
    - userId: string
    - dailyCount: number
    - totalCount: number
    - date: string (YYYY-MM-DD)
    - lastUpdated: timestamp

kids_content/
  {contentId}
    - title: string
    - description: string
    - contentType: string
    - category: string
    - url: string
    - thumbnailUrl: string
    - language: string
    - ageMin: number
    - ageMax: number
    - createdAt: timestamp

audio_content/
  {contentId}
    - title: string
    - description: string
    - category: string
    - url: string
    - artist: string
    - durationSeconds: number
    - language: string
    - thumbnailUrl: string
    - createdAt: timestamp

video_content/
  {contentId}
    - title: string
    - description: string
    - url: string
    - thumbnailUrl: string
    - category: string
    - durationSeconds: number
    - language: string
    - ageGroup: string
    - createdAt: timestamp

pdf_content/
  {contentId}
    - title: string
    - description: string
    - url: string
    - category: string
    - language: string
    - pageCount: number
    - author: string
    - thumbnailUrl: string
    - createdAt: timestamp
```

## Testing the Setup

1. Run the app:
   ```bash
   flutter run
   ```

2. Test anonymous authentication
3. Check Firebase Console for data
4. Monitor Firestore reads/writes

## Switching to Production

Before deploying to production:

1. Replace test security rules with production rules from `firestore.rules`
2. Enable additional authentication methods if needed
3. Set up backup and recovery
4. Configure billing alerts
5. Enable Cloud Monitoring

## Troubleshooting

- **"Missing google-services.json"**: Run `flutterfire configure`
- **Authentication fails**: Check Firebase Auth is enabled
- **Firestore access denied**: Review firestore.rules and authentication state
- **Missing dependencies**: Run `flutter pub get`
