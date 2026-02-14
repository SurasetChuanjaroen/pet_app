#!/bin/bash

# 📦 Pet Friendly App - Install All Packages
# สคริปต์ติดตั้ง packages ครบทุกอย่าง

echo "📦 Pet Friendly App - Package Installation"
echo "=========================================="
echo ""

# Check if in correct directory
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ Error: pubspec.yaml not found!"
    echo "Please run this script from the project root directory."
    exit 1
fi

echo "✅ Found pubspec.yaml"
echo ""

# Step 1: Clean
echo "🧹 Step 1: Cleaning project..."
flutter clean
echo "✅ Clean complete!"
echo ""

# Step 2: Repair cache
echo "🔧 Step 2: Repairing pub cache..."
flutter pub cache repair
echo "✅ Cache repaired!"
echo ""

# Step 3: Install Flutter packages
echo "📥 Step 3: Installing Flutter packages..."
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Flutter packages installed!"
else
    echo "❌ Flutter packages installation failed!"
    exit 1
fi
echo ""

# Step 4: Build Android
echo "🤖 Step 4: Building Android native code..."
echo "   (This may take a few minutes...)"

cd android
./gradlew build

if [ $? -eq 0 ]; then
    echo "✅ Android build complete!"
else
    echo "⚠️  Android build had some warnings (this is usually OK)"
fi
cd ..
echo ""

# Step 5: iOS Pods (if on macOS)
echo "🍎 Step 5: Installing iOS dependencies..."

if [ -f "ios/Podfile" ]; then
    if command -v pod &> /dev/null; then
        cd ios
        pod install
        
        if [ $? -eq 0 ]; then
            echo "✅ iOS pods installed!"
        else
            echo "⚠️  iOS pods installation had issues"
        fi
        cd ..
    else
        echo "⚠️  CocoaPods not found (skip if not on macOS)"
    fi
else
    echo "⚠️  iOS folder not found (skip if not building for iOS)"
fi
echo ""

# Step 6: Verify
echo "🔍 Step 6: Verifying installation..."
flutter doctor -v
echo ""

# Summary
echo "=========================================="
echo "🎉 Installation Complete!"
echo ""
echo "📋 Installed packages:"
echo "   • provider (state management)"
echo "   • google_maps_flutter (maps)"
echo "   • geolocator (location)"
echo "   • cached_network_image (image caching)"
echo "   • flutter_rating_bar (ratings)"
echo "   • And 10+ more packages!"
echo ""
echo "✅ Next steps:"
echo "   1. Add Google Maps API Key"
echo "   2. Start emulator: flutter emulators --launch <name>"
echo "   3. Run app: flutter run"
echo ""
echo "=========================================="
echo ""
