# Quick Start Guide 🚀

Get your Pet Friendly app running in 10 minutes!

## ⚡ Prerequisites

1. **Flutter SDK** installed (3.0.0+)
2. **Android Studio** or **VS Code** with Flutter extensions
3. **Xcode** (for iOS, macOS only)
4. **Google Maps API Key** ([Get one here](https://console.cloud.google.com/))

## 🏃 Quick Setup

### 1. Install Dependencies

```bash
cd pet_friendly_app
flutter pub get
```

### 2. Configure Google Maps API Key

#### Android
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_API_KEY_HERE"/>
```

#### iOS
Edit `ios/Runner/Info.plist`:
```xml
<key>GMSApiKey</key>
<string>YOUR_API_KEY_HERE</string>
```

### 3. Run the App

```bash
# Check devices
flutter devices

# Run on connected device
flutter run

# Or run in release mode
flutter run --release
```

## 📱 Test Data Available

The app includes mock data for 3 places:
- Puppy Café Bangkok
- Pet Paradise Restaurant
- Paws & Relax Hotel

## 🎯 Next Steps

### Essential
1. ✅ Replace Google Maps API Key with yours
2. ✅ Test app on physical device
3. ✅ Customize colors in `lib/config/theme.dart`
4. ✅ Add your app icon

### Backend Integration
1. Update API endpoint in `lib/services/places_service.dart`
2. Uncomment real API code
3. Test with your backend

### Customization
1. Change app name in `pubspec.yaml`
2. Update package name (Android & iOS)
3. Add your branding

## 🔧 Development Commands

```bash
# Hot reload (during development)
Press 'r' in terminal

# Hot restart
Press 'R' in terminal

# Format code
flutter format .

# Analyze code
flutter analyze

# Run tests
flutter test

# Build APK
flutter build apk

# Build iOS
flutter build ios
```

## 🐛 Common Issues

### "Flutter not found"
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

### "License not accepted" (Android)
```bash
flutter doctor --android-licenses
```

### "CocoaPods not found" (iOS)
```bash
sudo gem install cocoapods
cd ios && pod install
```

### Map not showing
1. Check API key is correct
2. Enable required APIs in Google Console
3. Restart app completely

## 📚 Documentation

- **README.md** - Project overview
- **SETUP_GUIDE.md** - Detailed setup
- **ARCHITECTURE.md** - Technical details
- **DEPLOYMENT_GUIDE.md** - Publishing guide

## 💬 Need Help?

1. Check existing documentation
2. Search GitHub issues
3. Ask in Flutter Discord/Reddit
4. Contact: support@petfriendly.app

## 🎨 Customization Quick Tips

### Change Primary Color
```dart
// lib/config/theme.dart
static const Color primaryColor = Color(0xFF6C63FF); // Change this
```

### Change App Name
```yaml
# pubspec.yaml
name: your_app_name
```

### Change Display Name
```xml
<!-- Android: android/app/src/main/AndroidManifest.xml -->
<application android:label="Your App Name">

<!-- iOS: ios/Runner/Info.plist -->
<key>CFBundleDisplayName</key>
<string>Your App Name</string>
```

## ✨ Features Checklist

Ready to use:
- ✅ Browse places
- ✅ Search & filter
- ✅ Map view
- ✅ Place details
- ✅ Write reviews
- ✅ Google Maps integration

Need configuration:
- ⚙️ Google Places API (for real data)
- ⚙️ Backend API (optional)
- ⚙️ User authentication
- ⚙️ Push notifications

## 🚀 Production Checklist

Before release:
- [ ] Remove debug code
- [ ] Update API endpoints
- [ ] Add real data
- [ ] Test thoroughly
- [ ] Create app icon
- [ ] Setup crash reporting
- [ ] Write privacy policy
- [ ] Prepare store listings

See **PRE_LAUNCH_CHECKLIST.md** for complete list.

---

Happy coding! 🎉

Questions? Open an issue on GitHub or contact support.
