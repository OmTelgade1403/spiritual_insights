# 🔥 Firebase Quick Setup

## 1. Get Project ID & Credentials

Go to Firebase Console → Project Settings (⚙️):

```
Project ID: spritualinsights14
```

Copy these:
- **API Key**
- **App ID**  
- **Messaging Sender ID**
- **Storage Bucket**

## 2. Update firebase_options.dart

File: `lib/firebase_options.dart`

Update the `android` section:
```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_API_KEY_HERE',
  appId: '1:123456789:android:YOUR_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'spritualinsights14',
  storageBucket: 'spritualinsights14.appspot.com',
);
```

## 3. Download google-services.json

1. Firebase Console → Add app → Android
2. Package: `com.spiritualinsights.spiritualinsights`
3. Download `google-services.json`
4. Place in: `android/app/google-services.json`

## 4. Enable Services

In Firebase Console:

**Authentication:**
- Go to Authentication → Get started
- Enable Email/Password

**Firestore:**
- Go to Firestore Database → Create database
- Select region
- Start in test mode

## 5. Run App

```powershell
flutter clean
flutter pub get
flutter run -d emulator-5554
```

## ✅ Test

- Sign up in app
- Check Firebase Console → Authentication
- User should appear ✅

---

Done! Basic Firebase is connected.
