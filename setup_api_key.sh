#!/bin/bash

# Pet Friendly App - API Key Setup Script
# Run this after getting your Google Maps API Key

echo "🔑 Pet Friendly App - API Key Setup"
echo "===================================="
echo ""

# Check if we're in the right directory
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ Error: Please run this script from the pet_friendly_app folder"
    exit 1
fi

# Get API key from user
echo "📝 Please enter your Google Maps API Key:"
read -p "API Key: " API_KEY

if [ -z "$API_KEY" ]; then
    echo "❌ Error: API Key cannot be empty"
    exit 1
fi

echo ""
echo "⚙️  Setting up API Key..."
echo ""

# Update Android
echo "📱 Updating Android configuration..."
if [ -f "android/app/src/main/AndroidManifest.xml" ]; then
    sed -i.bak "s/YOUR_GOOGLE_MAPS_API_KEY_HERE/$API_KEY/g" android/app/src/main/AndroidManifest.xml
    echo "   ✅ Android: AndroidManifest.xml updated"
else
    echo "   ⚠️  Android: AndroidManifest.xml not found"
fi

# Update iOS
echo "🍎 Updating iOS configuration..."
if [ -f "ios/Runner/Info.plist" ]; then
    sed -i.bak "s/YOUR_GOOGLE_MAPS_API_KEY_HERE/$API_KEY/g" ios/Runner/Info.plist
    echo "   ✅ iOS: Info.plist updated"
else
    echo "   ⚠️  iOS: Info.plist not found"
fi

echo ""
echo "✨ Setup Complete!"
echo ""
echo "🚀 Next steps:"
echo "   1. flutter pub get"
echo "   2. flutter run"
echo ""
echo "⚠️  Important: Backup files created (.bak)"
echo "   If something went wrong, restore from backup files"
echo ""
