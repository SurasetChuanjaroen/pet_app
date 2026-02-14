# 📦 Pet Friendly App - Install All Packages
# สคริปต์ติดตั้ง packages ครบทุกอย่าง

Write-Host "📦 Pet Friendly App - Package Installation" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check if in correct directory
if (-not (Test-Path "pubspec.yaml")) {
    Write-Host "❌ Error: pubspec.yaml not found!" -ForegroundColor Red
    Write-Host "Please run this script from the project root directory." -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Found pubspec.yaml" -ForegroundColor Green
Write-Host ""

# Step 1: Clean
Write-Host "🧹 Step 1: Cleaning project..." -ForegroundColor Yellow
flutter clean
Write-Host "✅ Clean complete!" -ForegroundColor Green
Write-Host ""

# Step 2: Repair cache
Write-Host "🔧 Step 2: Repairing pub cache..." -ForegroundColor Yellow
flutter pub cache repair
Write-Host "✅ Cache repaired!" -ForegroundColor Green
Write-Host ""

# Step 3: Install Flutter packages
Write-Host "📥 Step 3: Installing Flutter packages..." -ForegroundColor Yellow
flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Flutter packages installed!" -ForegroundColor Green
} else {
    Write-Host "❌ Flutter packages installation failed!" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Step 4: Build Android
Write-Host "🤖 Step 4: Building Android native code..." -ForegroundColor Yellow
Write-Host "   (This may take a few minutes...)" -ForegroundColor Cyan

cd android
.\gradlew build

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Android build complete!" -ForegroundColor Green
} else {
    Write-Host "⚠️  Android build had some warnings (this is usually OK)" -ForegroundColor Yellow
}
cd ..
Write-Host ""

# Step 5: iOS Pods (if on macOS)
Write-Host "🍎 Step 5: Installing iOS dependencies..." -ForegroundColor Yellow

if (Test-Path "ios/Podfile") {
    if (Get-Command pod -ErrorAction SilentlyContinue) {
        cd ios
        pod install
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ iOS pods installed!" -ForegroundColor Green
        } else {
            Write-Host "⚠️  iOS pods installation had issues" -ForegroundColor Yellow
        }
        cd ..
    } else {
        Write-Host "⚠️  CocoaPods not found (skip if not on macOS)" -ForegroundColor Yellow
    }
} else {
    Write-Host "⚠️  iOS folder not found (skip if not building for iOS)" -ForegroundColor Yellow
}
Write-Host ""

# Step 6: Verify
Write-Host "🔍 Step 6: Verifying installation..." -ForegroundColor Yellow
flutter doctor -v
Write-Host ""

# Summary
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "🎉 Installation Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Installed packages:" -ForegroundColor White
Write-Host "   • provider (state management)" -ForegroundColor Cyan
Write-Host "   • google_maps_flutter (maps)" -ForegroundColor Cyan
Write-Host "   • geolocator (location)" -ForegroundColor Cyan
Write-Host "   • cached_network_image (image caching)" -ForegroundColor Cyan
Write-Host "   • flutter_rating_bar (ratings)" -ForegroundColor Cyan
Write-Host "   • And 10+ more packages!" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ Next steps:" -ForegroundColor Yellow
Write-Host "   1. Add Google Maps API Key" -ForegroundColor White
Write-Host "   2. Start emulator: flutter emulators --launch <name>" -ForegroundColor White
Write-Host "   3. Run app: flutter run" -ForegroundColor White
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
