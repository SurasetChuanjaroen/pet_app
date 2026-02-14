#!/bin/bash

# 🔧 Pet Friendly App - Fix Missing Android/iOS Files
# สคริปต์สำหรับแก้ไขไฟล์ที่หายไป

echo "🔧 Pet Friendly App - Platform Files Fixer"
echo "=========================================="
echo ""

# Check if in correct directory
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ Error: pubspec.yaml not found!"
    echo "Please run this script from the project root directory."
    echo "Example: cd ~/Projects/pet_friendly_app"
    exit 1
fi

echo "✅ Found pubspec.yaml - You're in the correct directory"
echo ""

# Step 1: Recreate platform files
echo "📱 Step 1: Recreating Android platform files..."
flutter create --platforms=android .
echo "✅ Android files created!"
echo ""

echo "🍎 Step 2: Recreating iOS platform files..."
flutter create --platforms=ios .
echo "✅ iOS files created!"
echo ""

# Step 2: Update AndroidManifest.xml
echo "🔑 Step 3: Updating AndroidManifest.xml..."
MANIFEST_PATH="android/app/src/main/AndroidManifest.xml"

if [ -f "$MANIFEST_PATH" ]; then
    # Backup original
    cp "$MANIFEST_PATH" "$MANIFEST_PATH.bak"
    
    # Add permissions if not exists
    if ! grep -q "ACCESS_FINE_LOCATION" "$MANIFEST_PATH"; then
        echo "   Adding location permissions..."
        sed -i.tmp '/<manifest/a\
    <!-- Permissions -->\
    <uses-permission android:name="android.permission.INTERNET"/>\
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />\
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />\
' "$MANIFEST_PATH"
    fi
    
    # Add API key if not exists
    if ! grep -q "com.google.android.geo.API_KEY" "$MANIFEST_PATH"; then
        echo "   Adding Google Maps API Key placeholder..."
        sed -i.tmp 's|</application>|\
        <!-- Google Maps API Key -->\
        <meta-data\
            android:name="com.google.android.geo.API_KEY"\
            android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE"/>\
\
    </application>|' "$MANIFEST_PATH"
    fi
    
    rm -f "$MANIFEST_PATH.tmp"
    echo "✅ AndroidManifest.xml updated!"
else
    echo "⚠️  AndroidManifest.xml not found"
fi
echo ""

# Step 3: Update Info.plist
echo "🔑 Step 4: Updating Info.plist..."
PLIST_PATH="ios/Runner/Info.plist"

if [ -f "$PLIST_PATH" ]; then
    # Backup original
    cp "$PLIST_PATH" "$PLIST_PATH.bak"
    
    # Add location permissions if not exists
    if ! grep -q "NSLocationWhenInUseUsageDescription" "$PLIST_PATH"; then
        echo "   Adding location permissions..."
        sed -i.tmp 's|</dict>|\
	<!-- Location Permissions -->\
	<key>NSLocationWhenInUseUsageDescription</key>\
	<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>\
	<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>\
	<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>\
\
</dict>|' "$PLIST_PATH"
    fi
    
    # Add API key if not exists
    if ! grep -q "GMSApiKey" "$PLIST_PATH"; then
        echo "   Adding Google Maps API Key placeholder..."
        sed -i.tmp 's|</dict>|\
	<!-- Google Maps API Key -->\
	<key>GMSApiKey</key>\
	<string>YOUR_GOOGLE_MAPS_API_KEY_HERE</string>\
\
</dict>|' "$PLIST_PATH"
    fi
    
    rm -f "$PLIST_PATH.tmp"
    echo "✅ Info.plist updated!"
else
    echo "⚠️  Info.plist not found"
fi
echo ""

# Step 4: Run flutter pub get
echo "📦 Step 5: Installing dependencies..."
flutter pub get
echo ""

# Summary
echo "=========================================="
echo "🎉 Setup Complete!"
echo ""
echo "⚠️  IMPORTANT: Next Steps"
echo ""
echo "1. Get Google Maps API Key:"
echo "   https://console.cloud.google.com/"
echo ""
echo "2. Update API Key in:"
echo "   📱 $MANIFEST_PATH"
echo "   🍎 $PLIST_PATH"
echo ""
echo "3. Replace 'YOUR_GOOGLE_MAPS_API_KEY_HERE' with your actual API key"
echo ""
echo "4. Enable required APIs in Google Cloud Console:"
echo "   - Maps SDK for Android ✅"
echo "   - Maps SDK for iOS ✅"
echo "   - Places API ✅"
echo ""
echo "5. Run the app:"
echo "   flutter run"
echo ""
echo "=========================================="
echo ""
