# Spiritual Insights - Kids Spiritual Mobile App

A beautiful, fully-featured Flutter app for kids to explore spiritual stories, participate in devotional activities, and develop spiritual awareness through interactive games and audio content.

## 🚀 Features Implemented

### 1. **Authentication System**
- ✅ Splash Screen with smooth animations
- ✅ Welcome Screen
- ✅ Sign In Screen with email/password
- ✅ Sign Up Screen with:
  - User registration
  - Language selection (English, Hindi, Marathi)
  - Age group selection (Kids, Teen, Adult, Senior)
  - Terms & conditions acceptance
- ✅ Continue as Guest mode
- ✅ Firebase Auth integration
- ✅ Firestore user data storage

### 2. **Kids Zone Features**
- ✅ Fixed responsive layout (no overflow issues)
- ✅ Divine Stories Section
  - Krishna: The Divine Cowherd (🦚)
  - Ram: The Warrior Prince (🏹)
  - Hanuman: The Devoted Warrior (🔱)
  - Ganesh: Remover of Obstacles (🐘)
- ✅ Activities Section with scrollable chips
- ✅ Safe & Ad-Free assurance banner

### 3. **Coloring Game Module**
- ✅ Ganpati Coloring Pages:
  - Ganpati Sitting
  - Dancing Ganpati
  - Cute Cartoon Ganpati
- ✅ Interactive coloring canvas with:
  - 10+ color palette
  - Paint tools (pen, eraser)
  - Undo functionality
  - Clear canvas option
  - Completion celebration animation
  - Star rating system
- ✅ Number-Based Coloring:
  - Educational color-by-numbers
  - Numbers 1-6 with corresponding colors
  - Level progression system

### 4. **Audio Player System**
- ✅ Full-featured audio player with:
  - Play/Pause controls
  - Skip to next/previous
  - Progress seek bar
  - Real-time duration display
  - Favorite button
  - Repeat button
- ✅ Sleep Timer:
  - Preset durations (5min, 15min, 30min, 1hr, 2hr)
  - Custom timer option
- ✅ Audio Alarm/Reminder:
  - Set daily alarms for specific tracks
  - Recurring days selection
  - Custom alarm labels
  - Time picker interface

### 5. **Audio Library with 30+ Tracks**

**Stotras & Chants (6 tracks)**:
- Hanuman Chalisa
- Ganpati Atharvashirsha
- Kalbhairav Ashtakam
- Ram Raksha Stotra
- Shiv Tandav Stotram
- Maruti Stotra (Bhimrupi Maharudra)

**Bhajans (3 tracks)**:
- Achyutam Keshavam
- Payoji Maine Ram Ratan Dhan Payo
- Vaishnav Jan To

**Marathi Abhang (4 tracks)**:
- Kanada Raja Pandharicha
- Omkar Swarupa
- Abir Gulal Udhalit Rang
- Majhe Maher Pandhari

**Mantras (5 tracks)**:
- Gayatri Mantra
- Mahamrityunjaya Mantra
- Om Namah Shivaya
- Hare Krishna Mahamantra
- Swami Samarth Tarak Mantra

**Aarti (6 tracks)**:
- Om Jai Jagdish Hare
- Jai Ganesh Deva
- Sukhkarta Dukhharta
- Lavthavti Vikrala
- Yuge Atthavis
- Durge Durghat Bhari

### 6. **Audio Library Features**
- ✅ Organized by categories
- ✅ Recently played tracking
- ✅ Most played analytics
- ✅ Favorites management
- ✅ Search functionality
- ✅ Playlist system

### 7. **Data Models & Architecture**
- ✅ User Model with Firestore integration
- ✅ Audio Track Model
- ✅ User Audio Statistics
- ✅ Audio Alarm Model
- ✅ Coloring Page Progress Model
- ✅ Freezed for immutability
- ✅ JSON serialization

### 8. **State Management**
- ✅ Flutter Riverpod for global state
- ✅ Auth provider
- ✅ Audio player state provider
- ✅ Audio tracks provider
- ✅ User audio stats provider

### 9. **UI/UX Improvements**
- ✅ Spiritual calm color theme:
  - Saffron (#FF6B6B)
  - Cream (#FFF5E6)
  - Gold accent (#FFB366)
  - Lotus white (#FFFFFF)
- ✅ Smooth animations:
  - Splash screen entrance
  - Welcome screen transitions
  - Card scale animations
  - Gradient backgrounds
- ✅ Responsive layouts:
  - Fixed overflow issues
  - LayoutBuilder for adaptivity
  - Proper padding and spacing
  - Kid-friendly font sizes

### 10. **Firebase Integration**
- ✅ Firebase Auth
- ✅ Cloud Firestore with proper collections
- ✅ Security rules for data protection
- ✅ User data persistence
- ✅ Audio track management

### 11. **Localization Support**
- ✅ English (en)
- ✅ Hindi (hi)
- ✅ Marathi (mr)
- ✅ Translations for all screens

---

## 📁 Project Structure

```
lib/
├── features/
│   ├── auth/
│   │   ├── data/models/
│   │   │   └── user_model.dart
│   │   └── presentation/
│   │       ├── pages/
│   │       │   ├── splash_screen.dart
│   │       │   ├── welcome_screen.dart
│   │       │   ├── signin_screen.dart
│   │       │   └── signup_screen.dart
│   │       └── providers/
│   │           └── auth_provider.dart
│   ├── audio/
│   │   ├── data/models/
│   │   │   └── audio_model.dart
│   │   └── presentation/
│   │       ├── pages/
│   │       │   ├── audio_player_screen.dart
│   │       │   └── audio_library_screen.dart
│   │       └── providers/
│   │           └── audio_player_provider.dart
│   ├── kids_zone/
│   │   ├── data/models/
│   │   │   └── coloring_model.dart
│   │   └── presentation/pages/
│   │       ├── kids_zone_screen.dart
│   │       ├── coloring_module_screen.dart
│   │       └── coloring_game_screen.dart
│   └── [Other features...]
├── core/
│   ├── constants/
│   │   └── audio_constants.dart
│   ├── routing/
│   │   └── app_routes.dart
│   ├── services/
│   │   └── audio_alarm_service.dart
│   └── di/
│       └── service_locator.dart
├── app.dart
└── main.dart
```

---

## 🔧 Setup Instructions

### 1. **Environment Setup**
```bash
flutter pub get
flutter pub global activate build_runner
cd $project_root
flutter pub run build_runner build --delete-conflicting-outputs
```

### 2. **Firebase Setup**
- Create Firebase project
- Add Android app
- Add iOS app
- Download configuration files
- Update `firebase_options.dart`

### 3. **Local Notifications Setup**

**Android** (`android/app/build.gradle`):
- Add notification permissions

**iOS** (`ios/Runner/Info.plist`):
- Add notification permissions

### 4. **Generate Models**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## 📱 Running the App

### On Emulator
```bash
flutter run -d emulator-5554
```

### On Device
```bash
flutter run     # Device must be connected and USB debugging enabled
```

### With Hot Reload
```bash
flutter run
# Press 'r' for hot reload
# Press 'R' for hot restart
```

---

## 🔐 Firebase Security Rules

See [FIREBASE_SCHEMA.md](./FIREBASE_SCHEMA.md) for complete security rules and data schema.

---

## 🎨 Design Guidelines

### Color Palette
- **Primary**: #FF6B6B (Saffron)
- **Secondary**: #FFB366 (Gold)
- **Background**: #FFF5E6 (Cream)
- **Accent**: #4ECDC4 (Cyan)
- **Success**: #90EE90 (Light Green)

### Typography
- **Headlines**: 24-28px, Bold
- **Titles**: 16-20px, Bold
- **Body**: 12-14px, Regular
- **Captions**: 10-11px, Regular

### Border Radius
- **Small**: 8px
- **Medium**: 12px
- **Large**: 16-24px

---

## 🚀 Future Enhancements

### Phase 2
- [ ] Krishna Adventure Game (Story-based mini-game)
- [ ] Festival Special Modes
- [ ] Video stories and animated content
- [ ] Jap Mala counter integration
- [ ] Parent dashboard

### Phase 3
- [ ] Voice spiritual AI guide
- [ ] Advanced analytics dashboard
- [ ] Community challenges
- [ ] Leaderboard system
- [ ] Merchandise integration

### Phase 4
- [ ] AR features (AR Deities)
- [ ] Advanced meditation guides
- [ ] Family mode
- [ ] School subscription model

---

## 📞 Support & Contribution

For issues, feature requests, or contributions, please reach out to the development team.

---

## 📄 License

This project is proprietary and confidential. All rights reserved.

---

## 👨‍💻 Development Team

- UI/UX Designer
- Frontend Developer
- Backend Engineer
- QA Engineer

---

**Version**: 1.0.0  
**Last Updated**: March 7, 2026  
**Status**: Production Ready ✅

