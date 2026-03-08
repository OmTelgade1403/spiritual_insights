# 🔥 Firebase Setup Guide

Complete step-by-step guide to connect your Spiritual Insights app to Firebase.

---

## 📋 Prerequisites

- Firebase account (free at https://firebase.google.com)
- Flutter app properly initialized ✅
- Android emulator or device ready

---

## 🚀 Step 1: Create Firebase Project

### 1.1 Go to Firebase Console
1. Visit https://console.firebase.google.com
2. Click **"Create a project"**
3. Enter project name: `spiritual-insights-app`
4. Click **Continue**

### 1.2 Enable Google Analytics (Optional)
- Select **Enable Google Analytics for this project**
- Choose or create Analytics account
- Click **Create project**
- Wait for project creation to complete (~2 minutes)

### 1.3 Access Your Project
- Once ready, click **Continue**
- You'll be in the Firebase Console dashboard

---

## 📱 Step 2: Register Android App

### 2.1 Add Android App
1. In Firebase Console, click **Add app** → **Android**
2. Fill in the form:

   **Package name**: `com.spiritualinsights.spiritualinsights`
   
   **App nickname** (optional): `Spiritual Insights`
   
   **Debug signing certificate SHA-1** (optional, leave blank for now):

3. Click **Register app**

### 2.2 Download google-services.json
1. Click **Download google-services.json**
2. Save the file to: `android/app/google-services.json`

⚠️ **Important**: The exact path must be:
```
c:\Users\Om Telgade\OneDrive\Desktop\spiritial_insights\android\app\google-services.json
```

### 2.3 Verify Firebase Dependencies
The next screen shows required dependencies. ✅ These are already in your `pubspec.yaml`:
- firebase_core: ^2.28.0
- firebase_auth: ^4.19.0
- cloud_firestore: ^4.16.0

Click **Skip** (already configured)

---

## 🔐 Step 3: Update firebase_options.dart

### 3.1 Use FlutterFire CLI (Recommended)

**Install CLI globally:**
```bash
dart pub global activate flutterfire_cli
```

**Run configuration:**
```bash
cd "c:\Users\Om Telgade\OneDrive\Desktop\spiritial_insights"
flutterfire configure --project=spiritual-insights-app
```

This will:
✅ Auto-detect your Firebase project
✅ Update `firebase_options.dart` with real credentials
✅ Configure all platforms

### 3.2 Manual Configuration (If CLI Fails)

1. Go to Firebase Console → **Project settings** (⚙️ icon)
2. Select **Android** tab
3. Copy these values and replace in `firebase_options.dart`:
   - `apiKey`
   - `appId`
   - `messagingSenderId`
   - `projectId`
   - `storageBucket`

**Example**: Update `android` section in `firebase_options.dart`:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'AIzaSyDxxxxxxxxxxx...',  // From Firebase Console
  appId: '1:123456789:android:abcdefg...',
  messagingSenderId: '123456789',
  projectId: 'spiritual-insights-app',
  storageBucket: 'spiritual-insights-app.appspot.com',
);
```

---

## 🗄️ Step 4: Enable Firebase Services

### 4.1 Enable Authentication
1. Go to Firebase Console → **Authentication** (left menu)
2. Click **Get started**
3. Enable **Email/Password**:
   - Click **Email/Password**
   - Toggle **Enable**
   - Click **Save**

### 4.2 Enable Firestore Database
1. Go to **Firestore Database** (left menu)
2. Click **Create database**
3. Choose:
   - **Location**: Select nearest region
   - **Security rules**: Select **Start in test mode**
4. Click **Create**
5. Wait for Firestore to initialize

### 4.3 Update Security Rules
1. Go to **Firestore Database** → **Rules** tab
2. Replace the rules with production rules from [FIREBASE_SCHEMA.md](FIREBASE_SCHEMA.md)

**Current test rules are OK for development**, but update before production.

### 4.4 Enable Storage (Optional, for audio files)
1. Go to **Storage** (left menu)
2. Click **Get started**
3. Keep default location
4. Choose **Start in test mode**
5. Click **Create**

---

## 🔧 Step 5: Configure Android Project

### 5.1 Verify AndroidManifest.xml
File: `android/app/src/main/AndroidManifest.xml`

Should include internet permission (usually already there):
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

### 5.2 Build Gradle Configuration
The `android/app/build.gradle.kts` should already have:
```
plugins {
    id 'com.android.application'
    id 'kotlin-android'
    id 'com.google.gms.google-services'  // Firebase plugin
}
```

If missing, add this line in the `plugins` block.

---

## 🛠️ Step 6: Generate Models

Generate Freezed models with your Firebase configuration:

```bash
cd "c:\Users\Om Telgade\OneDrive\Desktop\spiritial_insights"
flutter pub run build_runner build --delete-conflicting-outputs
```

**Expected output**:
```
✓ Building...
✓ Completed
```

**Generated files**:
- `user_model.freezed.dart`
- `user_model.g.dart`
- `audio_model.freezed.dart`
- etc.

---

## 🚀 Step 7: Test Firebase Connection

### 7.1 Clean and Get Dependencies
```bash
cd "c:\Users\Om Telgade\OneDrive\Desktop\spiritial_insights"
flutter clean
flutter pub get
```

### 7.2 Run App on Emulator
```bash
flutter run -d emulator-5554
```

### 7.3 Test Sign Up
1. App opens to Splash screen
2. Navigate to Welcome → Sign Up
3. Register with email: `test@example.com` and password
4. Check Firebase Console → **Authentication** tab
5. New user should appear there ✅

### 7.4 Monitor Logs
In terminal, search for Firebase logs:
```
firebase
```

Should see:
```
I/Firestore: (3.3.0) Listener Registered
...
```

---

## ✅ Verification Checklist

After setup, verify:

- [ ] `google-services.json` in `android/app/`
- [ ] `firebase_options.dart` has real credentials (not `YOUR_*` placeholders)
- [ ] Firebase Console shows your project
- [ ] Authentication tab shows configured methods
- [ ] Firestore Database created and accessible
- [ ] Models generated successfully
- [ ] App runs without Firebase errors
- [ ] Can create user account and see it in Firebase Console

---

## 🐛 Troubleshooting

### Issue: "google-services.json not found"
**Solution**: 
- Verify file location: `android/app/google-services.json`
- Rebuild: `flutter clean && flutter pub get`

### Issue: "Google Play Services error"
**Cause**: Emulator missing Google Play Services
**Solution**: Use emulator with Google APIs (like `Pixel_7` with API level 33+)

### Issue: "Firebase app not initialized"
**Cause**: Firebase initialization failed
**Solution**:
- Check Firebase credentials in `firebase_options.dart`
- Verify internet connection
- Check Android internet permission

### Issue: "PlatformException(firebase_auth, ...)"
**Cause**: Firebase Auth not enabled
**Solution**:
1. Go to Firebase Console
2. → Authentication → Get started
3. Enable Email/Password
4. Restart app

### Issue: "Firestore error: permission-denied"
**Cause**: Firestore rules too restrictive
**Solution**:
1. Go to Firebase Console → Firestore → Rules
2. Set to **test mode** for development (or update security rules)

---

## 🔐 Security Rules for Development

**Temporary (Development Only)**:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;  // ⚠️ NOT SECURE - Dev only
    }
  }
}
```

**Production** (see [FIREBASE_SCHEMA.md](FIREBASE_SCHEMA.md)):
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /audio_tracks/{trackId} {
      allow read: if true;
      allow write: if false;
    }
  }
}
```

---

## 📊 Expected Database Structure

After first user signup, Firestore will have:

```
firestore/
  ├── users/
  │   └── {userId}/
  │       ├── name: "User Name"
  │       ├── email: "user@example.com"
  │       ├── language: "en"
  │       ├── ageGroup: "teen"
  │       └── createdAt: timestamp
  │
  ├── audio_tracks/
  │   ├── track_001/
  │   ├── track_002/
  │   └── ...
  │
  └── audio_alarms/
      └── Optional alarm data
```

---

## 🎯 Next Steps

1. ✅ **Setup Complete** → Run app and test sign up
2. → **Add Audio Files** → Upload to Firebase Storage
3. → **Create Coloring Assets** → Add SVG/PNG images
4. → **Beta Testing** → Test with real users
5. → **Production Deployment** → Update security rules

---

## 📞 Need Help?

**Resources**:
- Firebase Docs: https://firebase.google.com/docs
- FlutterFire: https://firebase.flutter.dev
- This Project: See `FIRE_BASE_SCHEMA.md` for data models

**Common Issues**:
- Check Google Play Services on emulator: All tests should pass
- Verify internet connection: Firebase needs active connection
- Check Firebase Console credentials: Must match `firebase_options.dart`

---

## 🎉 Success Indicators

✅ **Firebase is properly connected when:**
1. App initializes without errors
2. Can sign up and see user in Firebase Console
3. Can sign in with created account
4. Can read/write Firestore data
5. No Firebase-related errors in console logs

**Status**: Ready for Firebase connection! 🚀

