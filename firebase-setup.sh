#!/bin/bash
# Firebase Setup Script for Spiritual Insights App
# This script automates the Firebase connection process

echo "🔥 Firebase Setup Script"
echo "========================"
echo ""

# Get project directory
PROJECT_DIR="c:\Users\Om Telgade\OneDrive\Desktop\spiritial_insights"
cd "$PROJECT_DIR"

echo "📁 Project directory: $PROJECT_DIR"
echo ""

# Step 1: Check if flutterfire CLI is installed
echo "Step 1️⃣  : Checking FlutterFire CLI..."
if dart pub global list | grep -q flutterfire_cli; then
    echo "✅ FlutterFire CLI already installed"
else
    echo "📥 Installing FlutterFire CLI..."
    dart pub global activate flutterfire_cli
    echo "✅ FlutterFire CLI installed"
fi

echo ""
echo "Step 2️⃣ : Configure Firebase"
echo "-------------------------------"
echo ""
echo "⚠️  Important: Make sure you have:"
echo "   1. Created a Firebase project at https://console.firebase.google.com"
echo "   2. Downloaded google-services.json"
echo "   3. Placed it in: android/app/google-services.json"
echo ""
echo "Running: flutterfire configure"
echo ""

# Step 2: Run FlutterFire CLI configure
flutterfire configure \
  --project=spiritual-insights-app \
  --ios-out=ios/Runner/GoogleService-Info.plist \
  --android-out=android/app/google-services.json

if [ $? -eq 0 ]; then
    echo "✅ FlutterFire configuration complete"
else
    echo "❌ FlutterFire configuration failed"
    echo "   Try running: flutterfire configure --project=spiritual-insights-app"
    exit 1
fi

echo ""
echo "Step 3️⃣  : Clean and get dependencies"
echo "-------------------------------"
flutter clean
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed"
else
    echo "❌ Dependency installation failed"
    exit 1
fi

echo ""
echo "Step 4️⃣  : Generate Flutter models"
echo "-------------------------------"
flutter pub run build_runner build --delete-conflicting-outputs

if [ $? -eq 0 ]; then
    echo "✅ Models generated successfully"
else
    echo "❌ Model generation failed"
    exit 1
fi

echo ""
echo "✅ Firebase Setup Complete!"
echo ""
echo "📝 Next steps:"
echo "   1. Go to Firebase Console: https://console.firebase.google.com"
echo "   2. Enable Authentication (Email/Password)"
echo "   3. Enable Firestore Database (test mode)"
echo "   4. Update Firestore security rules"
echo ""
echo "🚀 Run the app:"
echo "   flutter run -d emulator-5554"
echo ""
echo "✨ Happy coding!"
