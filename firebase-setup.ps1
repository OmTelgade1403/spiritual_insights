# Firebase Setup Script for Spiritual Insights App (PowerShell)
# Run this with: Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process; .\firebase-setup.ps1

Write-Host "🔥 Firebase Setup Script for Windows" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Get project directory
$ProjectDir = "c:\Users\Om Telgade\OneDrive\Desktop\spiritial_insights"
Set-Location $ProjectDir

Write-Host "📁 Project directory: $ProjectDir" -ForegroundColor Yellow
Write-Host ""

# Step 1: Check if flutterfire CLI is installed
Write-Host "Step 1️⃣  : Checking FlutterFire CLI..." -ForegroundColor Cyan
$PubGlobalList = dart pub global list | Out-String
if ($PubGlobalList -contains "flutterfire_cli") {
    Write-Host "✅ FlutterFire CLI already installed" -ForegroundColor Green
} else {
    Write-Host "📥 Installing FlutterFire CLI..." -ForegroundColor Yellow
    dart pub global activate flutterfire_cli
    Write-Host "✅ FlutterFire CLI installed" -ForegroundColor Green
}

Write-Host ""
Write-Host "Step 2️⃣  : Configure Firebase" -ForegroundColor Cyan
Write-Host "-------------------------------" -ForegroundColor Cyan
Write-Host ""
Write-Host "⚠️  Important: Make sure you have:" -ForegroundColor Yellow
Write-Host "   1. Created a Firebase project at https://console.firebase.google.com" -ForegroundColor Yellow
Write-Host "   2. Downloaded google-services.json" -ForegroundColor Yellow
Write-Host "   3. Placed it in: android/app/google-services.json" -ForegroundColor Yellow
Write-Host ""
Write-Host "Running: flutterfire configure" -ForegroundColor Yellow
Write-Host ""

# Step 2: Run FlutterFire CLI configure
Write-Host "Select your Firebase project and configure..." -ForegroundColor Cyan
flutterfire configure --project=spiritual-insights-app

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ FlutterFire configuration complete" -ForegroundColor Green
} else {
    Write-Host "❌ FlutterFire configuration failed" -ForegroundColor Red
    Write-Host "   Try running manually: flutterfire configure --project=spiritual-insights-app" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Step 3️⃣  : Clean and get dependencies" -ForegroundColor Cyan
Write-Host "-------------------------------" -ForegroundColor Cyan
flutter clean
$null = flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Dependencies installed" -ForegroundColor Green
} else {
    Write-Host "❌ Dependency installation failed" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 4️⃣  : Generate Flutter models" -ForegroundColor Cyan
Write-Host "-------------------------------" -ForegroundColor Cyan
flutter pub run build_runner build --delete-conflicting-outputs

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Models generated successfully" -ForegroundColor Green
} else {
    Write-Host "❌ Model generation failed" -ForegroundColor Red
    Write-Host "   Try manually: flutter pub run build_runner build --delete-conflicting-outputs" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "✅ Firebase Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Next steps:" -ForegroundColor Cyan
Write-Host "   1. Go to Firebase Console: https://console.firebase.google.com"
Write-Host "   2. Enable Authentication (Email/Password)"
Write-Host "   3. Enable Firestore Database (test mode)"
Write-Host "   4. Update Firestore security rules"
Write-Host ""
Write-Host "🚀 Run the app:" -ForegroundColor Green
Write-Host "   flutter run -d emulator-5554"
Write-Host ""
Write-Host "✨ Happy coding!" -ForegroundColor Magenta
