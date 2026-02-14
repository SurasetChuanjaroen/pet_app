# 🔧 Pet Friendly App - Fix Missing Android/iOS Files
# สคริปต์สำหรับแก้ไขไฟล์ที่หายไป

Write-Host "🔧 Pet Friendly App - Platform Files Fixer" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check if in correct directory
if (-not (Test-Path "pubspec.yaml")) {
    Write-Host "❌ Error: pubspec.yaml not found!" -ForegroundColor Red
    Write-Host "Please run this script from the project root directory." -ForegroundColor Yellow
    Write-Host "Example: cd D:\PROJECT\GITHUB\PET_FRIENDLY_APP" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Found pubspec.yaml - You're in the correct directory" -ForegroundColor Green
Write-Host ""

# Step 1: Recreate platform files
Write-Host "📱 Step 1: Recreating Android platform files..." -ForegroundColor Yellow
flutter create --platforms=android .
Write-Host "✅ Android files created!" -ForegroundColor Green
Write-Host ""

Write-Host "🍎 Step 2: Recreating iOS platform files..." -ForegroundColor Yellow
flutter create --platforms=ios .
Write-Host "✅ iOS files created!" -ForegroundColor Green
Write-Host ""

# Step 2: Update AndroidManifest.xml
Write-Host "🔑 Step 3: Updating AndroidManifest.xml..." -ForegroundColor Yellow
$manifestPath = "android\app\src\main\AndroidManifest.xml"

if (Test-Path $manifestPath) {
    $manifest = Get-Content $manifestPath -Raw
    
    # Check if already has permissions
    if ($manifest -notmatch "ACCESS_FINE_LOCATION") {
        Write-Host "   Adding location permissions..." -ForegroundColor Cyan
        
        $permissions = @"
    <!-- Permissions -->
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />

"@
        $manifest = $manifest -replace '<application', "$permissions`n    <application"
    }
    
    # Check if already has API key
    if ($manifest -notmatch "com.google.android.geo.API_KEY") {
        Write-Host "   Adding Google Maps API Key placeholder..." -ForegroundColor Cyan
        
        $apiKey = @"

        <!-- Google Maps API Key -->
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE"/>
"@
        $manifest = $manifest -replace '</application>', "        $apiKey`n    </application>"
    }
    
    Set-Content $manifestPath $manifest
    Write-Host "✅ AndroidManifest.xml updated!" -ForegroundColor Green
} else {
    Write-Host "⚠️  AndroidManifest.xml not found" -ForegroundColor Yellow
}
Write-Host ""

# Step 3: Update Info.plist
Write-Host "🔑 Step 4: Updating Info.plist..." -ForegroundColor Yellow
$plistPath = "ios\Runner\Info.plist"

if (Test-Path $plistPath) {
    $plist = Get-Content $plistPath -Raw
    
    # Check if already has location permissions
    if ($plist -notmatch "NSLocationWhenInUseUsageDescription") {
        Write-Host "   Adding location permissions..." -ForegroundColor Cyan
        
        $permissions = @"
	<!-- Location Permissions -->
	<key>NSLocationWhenInUseUsageDescription</key>
	<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>
	<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
	<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>
	
"@
        $plist = $plist -replace '</dict>', "$permissions`n</dict>"
    }
    
    # Check if already has API key
    if ($plist -notmatch "GMSApiKey") {
        Write-Host "   Adding Google Maps API Key placeholder..." -ForegroundColor Cyan
        
        $apiKey = @"
	<!-- Google Maps API Key -->
	<key>GMSApiKey</key>
	<string>YOUR_GOOGLE_MAPS_API_KEY_HERE</string>
	
"@
        $plist = $plist -replace '</dict>', "$apiKey`n</dict>"
    }
    
    Set-Content $plistPath $plist
    Write-Host "✅ Info.plist updated!" -ForegroundColor Green
} else {
    Write-Host "⚠️  Info.plist not found" -ForegroundColor Yellow
}
Write-Host ""

# Step 4: Run flutter pub get
Write-Host "📦 Step 5: Installing dependencies..." -ForegroundColor Yellow
flutter pub get
Write-Host ""

# Summary
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "🎉 Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "⚠️  IMPORTANT: Next Steps" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Get Google Maps API Key:" -ForegroundColor White
Write-Host "   https://console.cloud.google.com/" -ForegroundColor Cyan
Write-Host ""
Write-Host "2. Update API Key in:" -ForegroundColor White
Write-Host "   📱 $manifestPath" -ForegroundColor Cyan
Write-Host "   🍎 $plistPath" -ForegroundColor Cyan
Write-Host ""
Write-Host "3. Replace 'YOUR_GOOGLE_MAPS_API_KEY_HERE' with your actual API key" -ForegroundColor White
Write-Host ""
Write-Host "4. Enable required APIs in Google Cloud Console:" -ForegroundColor White
Write-Host "   - Maps SDK for Android ✅" -ForegroundColor Green
Write-Host "   - Maps SDK for iOS ✅" -ForegroundColor Green
Write-Host "   - Places API ✅" -ForegroundColor Green
Write-Host ""
Write-Host "5. Run the app:" -ForegroundColor White
Write-Host "   flutter run" -ForegroundColor Cyan
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
