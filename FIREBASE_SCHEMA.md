# Firebase Data Models Documentation

## 1. Users Collection

**Path**: `users/{userId}`

**Fields**:
```
{
  uid: String (auto-generated, same as doc ID)
  name: String
  email: String
  language: String (en | hi | mr)
  ageGroup: String (kids | teen | adult | senior)
  createdAt: Timestamp
  isGuest: Boolean
  profileImageUrl: String (optional)
  phoneNumber: String (optional)
}
```

**Example**:
```json
{
  "uid": "user123",
  "name": "Arjun Kumar",
  "email": "arjun@example.com",
  "language": "hi",
  "ageGroup": "kids",
  "createdAt": "2026-03-07T10:00:00Z",
  "isGuest": false
}
```

---

## 2. Audio Tracks Collection

**Path**: `audio_tracks/{trackId}`

**Fields**:
```
{
  trackId: String (auto-generated, same as doc ID)
  title: String
  category: String (stotra|bhajan|abhang|mantra|aarti)
  language: String (en|hi|mr)
  duration: Number (in seconds)
  audioUrl: String (Firebase Storage URL)
  thumbnail: String (Optional image URL)
  description: String
  artist: String
}
```

**Example**:
```json
{
  "trackId": "hanuman_chalisa_001",
  "title": "Hanuman Chalisa",
  "category": "stotra",
  "language": "hi",
  "duration": 825,
  "audioUrl": "https://firebasestorage.googleapis.com/...",
  "thumbnail": "https://...",
  "description": "An evocative 40-verse hymn devoted to Hanuman",
  "artist": "Spiritual Chants"
}
```

---

## 3. User Audio Stats Collection

**Path**: `user_audio_stats/{userId}`

**Fields**:
```
{
  userId: String (same as doc ID)
  recentPlayed: Array<String> (trackIds in chronological order)
  mostPlayed: Array<String> (sorted by play count)
  favorites: Array<String> (favorited trackIds)
  playCount: Map<String, Number> (trackId -> count)
}
```

**Example**:
```json
{
  "userId": "user123",
  "recentPlayed": ["hanuman_chalisa_001", "gayatri_mantra_002"],
  "mostPlayed": ["gayatri_mantra_002", "om_namah_shivaya_003"],
  "favorites": ["hanuman_chalisa_001", "gayatri_mantra_002"],
  "playCount": {
    "gayatri_mantra_002": 15,
    "hanuman_chalisa_001": 8
  }
}
```

---

## 4. Audio Alarms Collection

**Path**: `audio_alarms/{alarmId}`

**Fields**:
```
{
  alarmId: String (auto-generated, same as doc ID)
  userId: String (reference to user)
  trackId: String (reference to audio track)
  time: String (HH:mm format, e.g., "06:00")
  enabled: Boolean (default: true)
  repeatDaily: Boolean (default: true)
  repeatDays: Array<String> (["MON", "TUE", "WED", ...])
  label: String (optional, e.g., "Morning Meditation")
}
```

**Example**:
```json
{
  "alarmId": "alarm_001",
  "userId": "user123",
  "trackId": "hanuman_chalisa_001",
  "time": "06:00",
  "enabled": true,
  "repeatDaily": true,
  "repeatDays": ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"],
  "label": "Morning Hanuman Chalisa"
}
```

---

## 5. Coloring Progress Collection

**Path**: `coloring_progress/{userId}/{pageId}`

**Fields**:
```
{
  userId: String
  pageId: String
  completionPercentage: Number (0-100)
  isCompleted: Boolean
  stars: Number (0-3)
  lastModified: Timestamp
  coloredAreas: Map<String, String> (regionId -> hex color)
}
```

**Example**:
```json
{
  "userId": "user123",
  "pageId": "ganpati_01",
  "completionPercentage": 75,
  "isCompleted": false,
  "stars": 0,
  "lastModified": "2026-03-07T15:30:00Z",
  "coloredAreas": {
    "region_1": "#FF0000",
    "region_2": "#FFFF00"
  }
}
```

---

## Security Rules (firestore.rules)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users can only access their own data
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    // Audio tracks are readable by all, writable by admin only
    match /audio_tracks/{document=**} {
      allow read: if request.auth != null;
      allow write: if request.auth.token.admin == true;
    }
    
    // Users can access their own audio stats
    match /user_audio_stats/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    // Users can manage their own alarms
    match /audio_alarms/{alarmId} {
      allow read, write: if request.auth.uid == resource.data.userId;
      allow create: if request.auth.uid == request.resource.data.userId;
    }
    
    // Coloring progress - users can manage their own
    match /coloring_progress/{userId}/{document=**} {
      allow read, write: if request.auth.uid == userId;
    }
  }
}
```

---

## Firestore Indexes (Auto-created by queries)

### Recommended Composite Indexes:

1. **Audio tracks by category**
   - Collection: `audio_tracks`
   - Fields: `category` (Ascending), `language` (Ascending)

2. **User audio stats - recent played**
   - Collection: `user_audio_stats`
   - Fields: `userId` (Ascending), `recentPlayed` (Ascending)

3. **Audio alarms by user and time**
   - Collection: `audio_alarms`
   - Fields: `userId` (Ascending), `time` (Ascending)

---

## Data Import Strategy

1. **Pre-populate audio_tracks** with all stotras, bhajans, mantras, aartis during app initialization
2. **Create empty user_audio_stats** document when user signs up
3. **Manage audio_alarms** through the app's notification system

