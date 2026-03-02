# Spiritual Insights - Quick Start Guide

## 🚀 Get Up & Running in 15 Minutes

### Step 1: Prerequisites (5 min)

```bash
# Install Flutter (if not done)
# Download from: https://flutter.dev/docs/get-started/install

# Verify installation
flutter --version      # Should be 3.13.0+
dart --version         # Should be 3.1.0+

# Check system
flutter doctor
```

### Step 2: Project Setup (3 min)

```bash
# Navigate to project
cd spiritual_insights

# Get dependencies
flutter pub get

# Format code
dart format lib/

# Analyze code
flutter analyze
```

### Step 3: Configure Firebase (5 min)

**Option A: Using FlutterFire CLI (Recommended)**
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure your Firebase project
flutterfire configure
# Choose your Firebase project
# Select Android, iOS, or both
# CLI auto-generates firebase_options.dart
```

**Option B: Manual Configuration**

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project
3. Add your app (Android/iOS)
4. Download `google-services.json` (Android) and place in `android/app/`
5. Download config from iOS and add to Xcode
6. Update `firebase_options.dart` with your credentials

### Step 4: Run the App (2 min)

```bash
# List available devices
flutter devices

# Run on android emulator
flutter run -d emulator-5554

# Run on iOS simulator (Mac only)
flutter run -d iphone

# Run with hot reload enabled (automatic after first run)
# Press 'r' to hot reload
# Press 'R' to hot restart
```

## 📱 Testing the App

### Home Screen
✅ Preview all feature cards
✅ Tap to navigate to each section
✅ View today's quote and mantra

### Digital Jap Mala
✅ Tap the circle to increment counter
✅ Watch beads change color (counted → current → remaining)
✅ See real-time count display
✅ Tap "Reset" to start over
✅ Tap "Save Session" to persist (if authenticated)

### AI Guide
✅ Send a message (try "What is Om?")
✅ Receive wise spiritual guidance
✅ Continue the conversation

### Kids Zone
✅ View colorful story cards
✅ Tap each story (shows snackbar)
✅ See fun activity buttons

### Audio, Videos, Books
✅ GridView/ListView displays content
✅ Tap to preview (in development)

### Settings
✅ View available settings options

## 🔧 Common Tasks

### Add a New Feature

1. Create feature directory:
   ```bash
   mkdir -p lib/features/my_feature/presentation
   mkdir -p lib/features/my_feature/data
   mkdir -p lib/features/my_feature/domain (optional)
   ```

2. Create screen in `presentation/pages/`:
   ```dart
   class MyFeatureScreen extends ConsumerWidget {
     const MyFeatureScreen({Key? key}) : super(key: key);
   
     @override
     Widget build(BuildContext context, WidgetRef ref) {
       return Scaffold(
         appBar: AppBar(title: const Text('My Feature')),
         body: Center(child: Text('Hello World')),
       );
     }
   }
   ```

3. Add route in `lib/core/routing/app_routes.dart`:
   ```dart
   static const String myFeature = '/my_feature';
   
   case myFeature:
     return MaterialPageRoute(builder: (_) => const MyFeatureScreen());
   ```

4. Navigate:
   ```dart
   Navigator.pushNamed(context, '/my_feature');
   ```

### Add Firebase Collection

1. Define model in `lib/data/models/my_model.dart`:
   ```dart
   class MyModel extends Equatable {
     factory MyModel.fromFirestore(DocumentSnapshot doc) { /* ... */ }
     Map<String, dynamic> toFirestore() { /* ... */ }
   }
   ```

2. Create repository in `lib/data/repositories/my_repository.dart`:
   ```dart
   class MyRepository {
     Future<List<MyModel>> getAll() async {
       final snapshot = await _firestore.collection('my_data').get();
       return snapshot.docs.map((doc) => MyModel.fromFirestore(doc)).toList();
     }
   }
   ```

3. Create provider in `lib/core/providers/my_providers.dart`:
   ```dart
   final myDataProvider = FutureProvider((ref) {
     return ref.watch(myRepositoryProvider).getAll();
   });
   ```

4. Use in widget:
   ```dart
   final data = ref.watch(myDataProvider);
   ```

### Customize Theme

Edit `lib/config/theme_config.dart`:

```dart
static const Color primaryColor = Color(0xFF8B5D96); // Change here
static const Color secondaryColor = Color(0xFFE8B4D0);

// Update textTheme, inputDecorationTheme, etc.
```

### Add Localization String

1. Add to all `.arb` files in `assets/l10n/`:
   ```json
   {
     "myNewString": "Hello World"
   }
   ```

2. Generate:
   ```bash
   flutter gen-l10n
   ```

3. Use:
   ```dart
   // Not used in this version - implement custom localization
   // For now, strings are hardcoded
   ```

## 📚 Project File Guide

| File | Purpose |
|------|---------|
| `main.dart` | App entry point |
| `app.dart` | App configuration & theme |
| `pubspec.yaml` | Dependencies & assets |
| `firebase_options.dart` | Firebase credentials |
| `firestore.rules` | Firestore security |
| `l10n.yaml` | Localization config |
| `README.md` | Project overview |
| `FIREBASE_SETUP.md` | Firebase guide |
| `ARCHITECTURE.md` | Architecture details |
| `SAMPLE_DATA.md` | Firestore sample data |
| `AI_GUIDE_PROMPT.md` | AI fine-tuning prompt |

## 🐛 Troubleshooting

### "Flutter command not found"
```bash
# Add Flutter to PATH
export PATH="$PATH:`pwd`/flutter/bin"
```

### Firebase credentials not found
```bash
# Reconfigure Firebase
flutterfire configure --reconfigure

# Check firebase_options.dart has correct credentials
```

### Build errors
```bash
# Clean build
flutter clean
flutter pub get

# Rebuild
flutter run
```

### Hot reload not working
```bash
# Do full hot restart
Press 'R' in terminal

# Or manually
flutter run -d <device> --pause-after-load
```

### Firestore permission denied
```
- Check Firestore security rules are deployed (firebase deploy --only firestore:rules)
- Verify collection names match (case-sensitive)
- Enable anonymous authentication in Firebase Console
- Check user is authenticated before writing user-specific data
```

## 📊 Firestore Emulator (Optional)

For local development without costs:

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Initialize Firebase
firebase init emulators

# Start emulator
firebase emulators:start

# In main.dart, add before Firebase.initializeApp():
if (kDebugMode) {
  FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
  FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
}
```

## ✅ Pre-Deployment Checklist

- [ ] Flutter analyzer shows no errors: `flutter analyze`
- [ ] Code is formatted: `dart format lib/`
- [ ] All packages updated: `flutter pub upgrade`
- [ ] Firebase rules deployed: `firebase deploy --only firestore:rules`
- [ ] Sample data loaded in Firestore
- [ ] App tested on both Android emulator and iOS simulator
- [ ] Screenshots captured for app stores
- [ ] Privacy policy written
- [ ] Terms & Conditions documented
- [ ] Version number updated in `pubspec.yaml`
- [ ] Build number incremented

## 📱 Building for App Stores

### Android (Google Play)

```bash
# Create signed APK
flutter build apk --release --split-per-abi

# Or app bundle (preferred for Play Store)
flutter build appbundle --release

# Sign with your keystore (one-time)
# Detailed guide: flutter.dev/docs/deployment/android
```

### iOS (App Store)

```bash
# Build iOS app
flutter build ios --release

# Upload via Xcode or Transporter
# Detailed guide: flutter.dev/docs/deployment/ios
```

## 🔒 Security Checklist

- [ ] No hardcoded API keys
- [ ] Firebase rules restrict access appropriately
- [ ] User data encrypted in transit (HTTPS)
- [ ] Sensitive data not logged
- [ ] Authentication required for user-specific data
- [ ] Regular security updates
- [ ] Privacy policy compliant

## 📞 Getting Help

- **Flutter Docs**: https://flutter.dev/docs
- **Firebase Docs**: https://firebase.google.com/docs
- **Riverpod Docs**: https://riverpod.dev
- **Stack Overflow**: Tag questions with `flutter`, `firebase`
- **Flutter Community**: https://flutter.dev/community

## 🎓 Next Steps

1. ✅ Get familiar with the codebase
2. ✅ Run the app and explore features
3. ✅ Customize theme colors and content
4. ✅ Add your Firestore data
5. ✅ Test on real devices
6. ✅ Deploy to app stores

---

**Happy coding! May your spiritual journey be peaceful and enlightening. 🙏✨**
