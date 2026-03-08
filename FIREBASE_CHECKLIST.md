# ✅ Firebase Connection Checklist

Use this checklist to ensure Firebase is properly connected.

---

## 📋 Pre-Setup Requirements

- [ ] Create Firebase account at https://firebase.google.com
- [ ] Create new Firebase project named `spiritual-insights-app`
- [ ] Google Play Services available on Android emulator
- [ ] Internet connection active
- [ ] Dart SDK installed (check with: `dart --version`)
- [ ] Flutter SDK installed (check with: `flutter --version`)

---

## 🚀 Setup Steps

### Step 1: Create Firebase Project
- [ ] Go to https://console.firebase.google.com
- [ ] Click "Create project"
- [ ] Enter name: `spiritual-insights-app`
- [ ] Optional: Enable Google Analytics
- [ ] Wait for project creation (~2 minutes)

### Step 2: Register Android App
- [ ] Go to Firebase project → Add app → Android
- [ ] Enter package name: `com.spiritualinsights.spiritualinsights`
- [ ] Click "Register app"
- [ ] Click "Download google-services.json"
- [ ] Save to: `android/app/google-services.json`
- [ ] Verify file path is correct

### Step 3: Run Setup Script
**Windows (PowerShell):**
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
.\firebase-setup.ps1
```

**macOS/Linux (Bash):**
```bash
chmod +x firebase-setup.sh
./firebase-setup.sh
```

- [ ] FlutterFire CLI installed
- [ ] Firebase configure completed
- [ ] Dependencies installed (`flutter pub get`)
- [ ] Models generated (`build_runner` completed)

### Step 4: Enable Firebase Services
- [ ] Go to Firebase Console → Authentication
- [ ] Click "Get started"
- [ ] Enable "Email/Password"
- [ ] Toggle on and click "Save"

- [ ] Go to Firebase Console → Firestore Database
- [ ] Click "Create database"
- [ ] Choose nearest region
- [ ] Select "Start in test mode"
- [ ] Click "Create"

### Step 5: Update Security Rules
- [ ] Go to Firestore → Rules tab
- [ ] Copy rules from [FIREBASE_SCHEMA.md](FIREBASE_SCHEMA.md)
- [ ] Paste and publish

---

## 🧪 Testing

### Test Authentication
```powershell
flutter run -d emulator-5554
```

In app:
- [ ] Tap "Create Account"
- [ ] Enter name, email, password
- [ ] Select language and age group
- [ ] Tap "Sign Up"
- [ ] Look for success message
- [ ] Go to Firebase Console → Authentication
- [ ] Verify user appears in user list

### Test Firestore
- [ ] Sign up creates user in Firebase
- [ ] Go to Firebase Console → Firestore Database
- [ ] Check `users` collection
- [ ] Should see new user document with:
  - [ ] name
  - [ ] email
  - [ ] language
  - [ ] ageGroup
  - [ ] createdAt

### Monitor Logs
Terminal output should show:
- [ ] "Firebase initialized"
- [ ] No "Error initializing Firebase"
- [ ] No "Permission denied"
- [ ] No "Network error"

---

## ✅ Completion Verification

**Firebase is properly connected when:**

- [ ] ✅ `firebase_options.dart` has real credentials (not `YOUR_*`)
- [ ] ✅ `android/app/google-services.json` exists
- [ ] ✅ App runs without Firebase initialization errors
- [ ] ✅ Can create user account
- [ ] ✅ User appears in Firebase Console → Authentication
- [ ] ✅ User data appears in Firestore Database
- [ ] ✅ Can sign in with created account
- [ ] ✅ No "Permission denied" or auth errors

---

## 🐛 Troubleshooting

### Issue: google-services.json not found
```
Error: google-services.json missing
```
**Fix**: Copy file to exactly: `android/app/google-services.json`

### Issue: Firebase not initialized
```
Error: Firebase app not initialized
```
**Fix**: 
1. Check `firebase_options.dart` has real credentials
2. Run: `flutter clean && flutter pub get`
3. Restart app

### Issue: Authentication disabled
```
Error: Firebase Authentication is not enabled
```
**Fix**:
1. Go to Firebase Console → Authentication
2. Click "Get started"
3. Enable "Email/Password"

### Issue: Firestore permission denied
```
Error: permission-denied: Missing or insufficient permissions
```
**Fix** (for development):
1. Firestore → Rules tab
2. Update to test mode rules (allow all)
3. For production, use proper security rules

### Issue: FlutterFire CLI not found
```
Error: flutterfire is not recognized
```
**Fix**: Install CLI:
```powershell
dart pub global activate flutterfire_cli
```

---

## 📞 Need Help?

**Resources**:
- [Firebase Setup Guide](FIREBASE_SETUP_GUIDE.md) - Detailed setup instructions
- [Firebase Schema](FIREBASE_SCHEMA.md) - Data models and security rules
- [Implementation Guide](IMPLEMENTATION_GUIDE.md) - Feature setup
- Firebase Docs: https://firebase.google.com/docs

**Quick Links**:
- Firebase Console: https://console.firebase.google.com
- FlutterFire Docs: https://firebase.flutter.dev
- Flutter Docs: https://flutter.dev/docs

---

## 🎯 After Firebase is Connected

### Phase 1: Development Testing
- [ ] Test all auth flows (signup, signin, guest)
- [ ] Test Firestore read/write
- [ ] Test with multiple users
- [ ] Monitor performance

### Phase 2: Feature Integration
- [ ] Add audio player to Firestore
- [ ] Add coloring game progress tracking
- [ ] Add alarm scheduling to Firestore
- [ ] Add user preferences

### Phase 3: Production Preparation
- [ ] Update security rules
- [ ] Setup Firebase Analytics
- [ ] Setup error logging (Crashlytics)
- [ ] Performance profiling

---

## 📊 Expected Results

### In Terminal
```
Flutter run v3.38.7
firebase_core: Firebase initialized successfully ✅
app: Running on Android device
```

### In App
- Smooth navigation from Splash → Welcome
- Sign up form accepts input
- "Account created" message appears
- App navigates to Home screen

### In Firebase Console
- New user documents appear in `users` collection
- User has fields: name, email, language, ageGroup, createdAt
- No error logs in Analytics or Monitoring

---

## 🎉 Success!

**Firebase is connected and ready!** 🚀

Next steps:
1. Deploy to Android Play Store
2. Configure iOS and Apple App Store
3. Setup beta testing
4. Monitor analytics and errors

---

**Status**: Firebase Connection Checklist Active
**Created**: March 2026
**Updated**: As needed

