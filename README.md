# Spiritual Insights - Flutter Mobile App

A calm, devotional, modern spiritual mobile application for all age groups with multilingual support and AI-based spiritual guidance.

## 📱 Platforms
- **Android** (API 21+)
- **iOS** (11.0+)

## 🎯 Features

### Core Features
1. **🏠 Home Screen**
   - Daily spiritual quote
   - Today's mantra
   - Feature cards with quick access to all modules

2. **🧿 Digital Jap Mala**
   - Circular mala with 108 beads
   - Tap-to-count mechanism with animation
   - Daily and total count tracking
   - Save sessions to Firestore
   - Beautiful CustomPainter visualization

3. **🤖 AI Spiritual Guide**
   - Chat-style interface
   - Answers about mantras, shlokas, and stories
   - Calm, non-preachy tone
   - Age-appropriate responses
   - Ready for cloud function integration

4. **👶 Kids Zone**
   - Colorful, kid-friendly interface
   - Divine stories (Krishna, Ram, Hanuman, Ganesh)
   - Audio stories
   - Animated videos
   - Coloring pages and moral stories
   - Safe, ad-free environment

5. **🎵 Audio Library**
   - Bhajans (devotional songs)
   - Mantras
   - Aarti (prayers)
   - Meditation sessions
   - Streaming + offline support

6. **🎬 Video Library**
   - Spiritual short films
   - Kids animated stories
   - Festival special content
   - Temple documentaries

7. **📚 Books & PDFs**
   - Spiritual texts
   - Kids coloring books
   - Manuals and guides
   - Built-in PDF reader
   - Offline access support

## 🏗️ Architecture

### Clean Architecture with MVVM
```
lib/
├── core/               # Core utilities
│   ├── di/            # Dependency injection (Service Locator)
│   ├── providers/     # Riverpod global providers
│   └── routing/       # Navigation configuration
├── config/            # App configuration
│   ├── app_config.dart
│   └── theme_config.dart
├── data/              # Data layer
│   ├── models/        # Data models with Firestore serialization
│   └── repositories/  # Repository pattern implementations
├── features/          # Feature modules (clean separation)
│   ├── home/
│   ├── jap_mala/
│   ├── ai_guide/
│   ├── kids_zone/
│   ├── audio/
│   ├── videos/
│   └── books/
└── main.dart          # App entry point
```

### State Management
- **Riverpod** for global and local state
- **StateProvider** for simple state
- **FutureProvider** for async data
- **StreamProvider** for real-time Firestore data

### Design Pattern
- **Repository Pattern** for data access
- **Service Locator** for DI
- **Provider Pattern** for state management
- **Custom Painters** for mala visualization

## 🎨 Design System

### Color Palette
- **Primary**: `#8B5D96` (Temple Purple)
- **Secondary**: `#E8B4D0` (Soft Rose)
- **Tertiary**: `#FFC966` (Warm Gold)
- **Background**: `#FAF7F2` (Cream)
- **Surface**: `#FFFFFF` (White)

### Typography
- **Font Family**: Roboto
- Soft, readable, calming aesthetic
- Material 3 design system

## 🔐 Firebase Integration

### Services Used
- **Authentication**: Anonymous + Email/Password
- **Firestore**: Cloud database with real-time sync
- **Cloud Storage**: Media files (future)
- **Cloud Functions**: AI logic (future)

### Firestore Collections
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
    - date: string
    - lastUpdated: timestamp

kids_content/
audio_content/
video_content/
pdf_content/
```

See `FIREBASE_SETUP.md` for detailed Firebase configuration.

## 🌐 Localization (i18n)

Supported Languages:
- **English** (English)
- **Hindi** (हिंदी)
- **Marathi** (मराठी)

ARB files in `/assets/l10n/`:
- `app_en.arb`
- `app_hi.arb`
- `app_mr.arb`

## 📦 Dependencies

### Core
- `flutter_riverpod: ^2.4.10` - State management
- `firebase_core: ^2.24.0` - Firebase initialization
- `firebase_auth: ^4.15.0` - Authentication
- `cloud_firestore: ^4.14.0` - Database
- `get_it: ^7.6.0` - Service locator

### UI/Animation
- `animations: ^2.0.8` - Smooth transitions
- `material3` - Material 3 design

### Media
- `video_player: ^2.8.1` - Video playback
- `just_audio: ^0.9.34` - Audio playback
- `pdfx: ^2.6.0` - PDF viewer

### Utilities
- `equatable: ^2.0.5` - Value comparison
- `intl: ^0.19.0` - Internationalization
- `http: ^1.1.0` - HTTP requests
- `logger: ^2.0.1` - Logging

See `pubspec.yaml` for complete list.

## 🚀 Getting Started

### Prerequisites
✅ Flutter SDK (3.13.0+)
✅ Dart SDK (3.1.0+)
✅ Firebase Account
✅ Android Studio / Xcode (for emulator)

### Steps

1. **Install Flutter** (if not already installed)
   ```bash
   # Download from https://flutter.dev
   flutter doctor  # Verify installation
   ```

2. **Clone/Setup Project**
   ```bash
   # Navigate to project
   cd spiritual_insights
   ```

3. **Install Dependencies**
   ```bash
   flutter pub get
   ```

4. **Configure Firebase**
   ```bash
   # Install FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Configure your Firebase project
   flutterfire configure
   ```
   This creates `firebase_options.dart` with your Firebase credentials.

5. **Generate Localization Files**
   ```bash
   flutter gen-l10n
   ```

6. **Run the App**
   ```bash
   flutter run
   ```

   Or for specific platforms:
   ```bash
   flutter run -d android    # Android emulator
   flutter run -d ios        # iOS simulator
   ```

## 📄 Project Structure Explained

### `/lib/config`
- **app_config.dart**: App constants, Firebase collections, age groups
- **theme_config.dart**: Material 3 theme, colors, typography

### `/lib/core`
- **di/service_locator.dart**: Dependency injection setup
- **providers/**: Global Riverpod providers
- **routing/**: App route configuration

### `/lib/data`
- **models/**: Firestore data models with serialization
- **repositories/**: CRUD operations for each data type

### `/lib/features`
Each feature has:
- **presentation/pages**: Screens/full-page widgets
- **presentation/widgets**: Reusable UI components
- **data**: Feature-specific data access
- **domain**: Business logic (optional, for complex features)

## 🎮 Key Components

### DigitalMala Widget
```dart
DigitalMala(
  beadCount: 108,
  currentCount: 45,
  onBeadTapped: () { /* increment */ },
  onReset: () { /* reset */ },
)
```
- **MalaPainter**: Custom painter for circular mala
- **AnimationController**: Glow animation on tap
- Persists to Firestore

### DailyQuoteCard
- Streams daily content from Firestore
- Displays quote + mantra
- Responsive error handling

### FeatureCard
- Gradient background
- Tap-to-navigate
- Reusable across app

## 🔄 State Management Example

```dart
// Define state
final malaCountProvider = StateProvider<int>((ref) => 0);

// Watch in widget
@override
Widget build(BuildContext context, WidgetRef ref) {
  final count = ref.watch(malaCountProvider);
  final notifier = ref.read(malaCountProvider.notifier);
  
  return GestureDetector(
    onTap: () => notifier.state++,
    child: Text('Count: $count'),
  );
}
```

## 📡 Firebase Real-time Sync

```dart
// Stream user profile
final userStream = ref.watch(
  FutureProvider((ref) async {
    final repo = ref.watch(userRepositoryProvider);
    return repo.getUserProfile(userId);
  })
);

// Use in widget
userStream.when(
  loading: () => CircularProgressIndicator(),
  error: (err, _) => Text('Error: $err'),
  data: (user) => Text('Welcome, ${user?.language}'),
)
```

## 🎯 Development Workflow

1. **Create feature folders** under `/features`
2. **Define data models** in `/data/models`
3. **Create repositories** for data access
4. **Build UI screens** in `presentation/pages`
5. **Add Riverpod providers** for state
6. **Register routes** in `app_routes.dart`
7. **Test** with Firebase Emulator Suite

## 🧪 Testing

Run unit tests:
```bash
flutter test
```

Run with coverage:
```bash
flutter test --coverage
```

## 🛠️ Build & Deployment

### Android
```bash
flutter build apk --release     # APK
flutter build appbundle --release  # Play Store
```

### iOS
```bash
flutter build ios --release
```

## 📝 Code Standards

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use descriptive variable names
- Add comments for complex logic
- Organize imports (dart, package, relative)
- Run linter: `flutter analyze`
- Format code: `dart format lib/`

## 🌟 Future Enhancements

Phase 2:
- ✅ Voice-based AI guidance (Cloud Functions)
- ✅ Community chanting rooms
- ✅ Parent-child profiles
- ✅ Festival special modes
- ✅ Kanha-style kids game
- ✅ Offline sync capabilities
- ✅ Analytics & engagement tracking

## 📞 Support & Contribution

For issues or suggestions, refer to the Firebase setup guide and ensure:
- Firebase project is properly configured
- Security rules are deployed
- Required collections are created in Firestore
- Dependencies are up to date: `flutter pub upgrade`

## 📜 License

This project is part of the Spiritual Insights initiative.

---

**Made with 🙏 for spiritual seekers**
