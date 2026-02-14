# Frequently Asked Questions (FAQ)

## 🤔 General Questions

### What is Pet Friendly App?
Pet Friendly is a mobile app (Flutter-based) that helps pet owners find pet-friendly places like cafes, restaurants, hotels, and parks. It shows locations on a map, provides reviews, and displays menus/services.

### Which platforms does it support?
- Android (Android 5.0+)
- iOS (iOS 13.0+)
- Can be extended to Web and Desktop

### Is it free to use?
Yes, the app is free and open-source. You can use, modify, and distribute it.

### Does it require internet?
Yes, for:
- Loading place data
- Displaying maps
- Showing images
- Submitting reviews

Basic cached data can work offline temporarily.

## 🛠️ Development

### What version of Flutter is required?
Flutter 3.0.0 or higher with Dart 3.0.0+

### Can I use this for commercial projects?
Yes! The code is provided as-is for commercial or personal use.

### How do I change the app name?
1. Update `pubspec.yaml` → `name` field
2. Android: `AndroidManifest.xml` → `android:label`
3. iOS: `Info.plist` → `CFBundleDisplayName`
4. Update package name for production

### How do I change colors/theme?
Edit `lib/config/theme.dart`:
```dart
static const Color primaryColor = Color(0xFFYOURCOLOR);
```

### Can I add more categories?
Yes! Edit `lib/utils/constants.dart`:
```dart
static const List<String> categories = [
  'คาเฟ่',
  'ร้านอาหาร',
  'Your New Category',
];
```

### How do I add authentication?
1. Add Firebase Auth or your preferred auth package
2. Create login/register screens
3. Update providers to use user tokens
4. Protect API calls with authentication

## 🗺️ Google Maps

### Do I need a Google Maps API key?
Yes, absolutely required for:
- Displaying maps
- Showing markers
- Place search
- Directions

### How do I get an API key?
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a project
3. Enable Maps SDK for Android & iOS
4. Enable Places API
5. Create API Key in Credentials
6. Set restrictions (recommended)

### Which APIs need to be enabled?
Required:
- Maps SDK for Android
- Maps SDK for iOS
- Places API

Optional:
- Geocoding API
- Directions API
- Distance Matrix API

### How much does Google Maps cost?
- $200 free credit monthly
- After that: pay-as-you-go
- Maps: $2-7 per 1000 requests
- Set up billing alerts!

### API key not working?
Check:
1. ✅ API is enabled in Console
2. ✅ Billing is enabled
3. ✅ API key is correct
4. ✅ Restrictions match your app
5. ✅ No typos in AndroidManifest.xml / Info.plist
6. Wait 5-10 minutes after creating key

### How to restrict API key?
**Android:**
- Application restrictions: Android apps
- Add package name: `com.example.pet_friendly_app`
- Add SHA-1 fingerprint

**iOS:**
- Application restrictions: iOS apps  
- Add bundle ID: `com.example.petFriendlyApp`

## 📱 Features

### Does it have user accounts?
Not by default. You need to add authentication (Firebase Auth, etc.)

### Can users upload photos?
Not in the basic version. You'll need to:
1. Add image picker package
2. Setup cloud storage (Firebase Storage, AWS S3)
3. Handle image upload in reviews

### How are reviews stored?
Currently mock data. For production:
1. Setup backend database
2. Create review API endpoints
3. Update `places_service.dart` to use real APIs

### Can I add booking functionality?
Yes! You'll need to:
1. Add booking screens
2. Integrate payment gateway (Stripe, PayPal)
3. Create booking API
4. Add calendar functionality

### Does it work offline?
Limited:
- Cached data can display
- Maps need internet
- New searches need internet
- Consider adding:
  - `sqflite` for local database
  - `connectivity_plus` to detect offline mode

## 🔧 Technical Issues

### Build fails with "package not found"
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

### iOS build fails
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter clean
flutter run
```

### Map shows blank white screen
1. Check API key
2. Enable Maps SDK in Console
3. Restart app completely (not hot reload)
4. Check for errors in console

### Location permission not working
1. Check AndroidManifest.xml has permissions
2. Check Info.plist has usage descriptions
3. Test runtime permission request
4. Check device Location Services enabled

### Images not loading
1. Check internet connection
2. Verify image URLs are valid
3. Check CORS settings (for web images)
4. Use placeholder images as fallback

### App crashes on startup
1. Check console for errors
2. Verify all dependencies installed
3. Check API keys are valid
4. Test in debug mode first

## 🌐 Backend & Data

### Where does data come from?
Default: Mock data in `places_service.dart`

For production, you need:
1. Backend server (Node.js, Python, etc.)
2. Database (PostgreSQL, MongoDB, Firebase)
3. API endpoints
4. Update service to call real APIs

### Can I use Firebase?
Yes! Firebase works great:
- Firestore for database
- Cloud Functions for backend
- Storage for images
- Auth for users
- Analytics & Crashlytics

### How to integrate with my existing backend?
1. Update `lib/services/places_service.dart`
2. Change `baseUrl` to your API
3. Update HTTP calls
4. Map your data to `Place` model
5. Handle authentication tokens

### How to fetch data from Google Places?
Uncomment the code in `searchNearby()` in `places_service.dart`:
```dart
// Already provided, just uncomment and add API key
```

### Can I scrape data from social media?
⚠️ Be careful:
- Check Terms of Service
- Use official APIs when available
- Respect rate limits
- Facebook Graph API available
- Instagram Basic Display API available

## 📦 Deployment

### How to build APK?
```bash
flutter build apk --release
```
Find in: `build/app/outputs/flutter-apk/app-release.apk`

### How to build for iOS?
```bash
flutter build ios --release
```
Then open Xcode and Archive

### App size too large?
Optimize:
```bash
flutter build apk --split-per-abi
flutter build appbundle --release
```
- Use vector images
- Compress PNG/JPEG
- Remove unused packages
- Enable ProGuard/R8

### How to publish on Play Store?
See `DEPLOYMENT_GUIDE.md` for complete steps.

Quick version:
1. Create Developer account ($25)
2. Build App Bundle
3. Create store listing
4. Upload and submit

### How to publish on App Store?
See `DEPLOYMENT_GUIDE.md` for complete steps.

Quick version:
1. Create Developer account ($99/year)
2. Build IPA in Xcode
3. Upload via App Store Connect
4. Submit for review

## 💰 Costs

### What costs should I expect?

**One-time:**
- Google Play Console: $25
- Apple Developer: $99/year
- App icon design: $0-100 (optional)

**Monthly (estimated):**
- Google Maps API: $0-50 (with free tier)
- Backend hosting: $0-50 (depends on provider)
- Database: $0-25 (depends on usage)
- Storage: $0-10 (for images)
- Push notifications: $0-20 (depends on provider)

**Total first year:** ~$200-500
**Total recurring:** ~$0-200/month

Many services offer free tiers for small apps!

## 🔒 Security & Privacy

### Is user data secure?
- No authentication by default
- Add HTTPS for API calls
- Use encrypted storage for sensitive data
- Follow GDPR/privacy laws

### Do I need a privacy policy?
Yes, required by:
- Google Play Store
- Apple App Store
- GDPR (EU)
- CCPA (California)

Use generators or hire a lawyer.

### How to handle API keys securely?
- Never commit to git
- Use environment variables
- Use API key restrictions
- Rotate keys if exposed

## 📞 Support

### I found a bug, what should I do?
1. Check if it's a known issue
2. Try with latest code
3. Create GitHub issue with:
   - Description
   - Steps to reproduce
   - Screenshots
   - Device/OS version

### Can I get help with customization?
- Check documentation first
- Search GitHub issues
- Ask in Flutter community
- Consider hiring a developer

### How to contribute?
1. Fork the repository
2. Create feature branch
3. Make changes
4. Submit pull request
5. Follow code style

### Where to get help?
- GitHub Issues
- Flutter Discord
- Stack Overflow
- Reddit r/FlutterDev
- Email: support@petfriendly.app

## 🎓 Learning Resources

### New to Flutter?
- [Flutter.dev tutorials](https://flutter.dev/learn)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Udemy courses](https://www.udemy.com/topic/flutter/)
- YouTube channels: The Net Ninja, Academind

### New to Dart?
- [DartPad](https://dartpad.dev/) - online editor
- [Dart language tour](https://dart.dev/guides/language/language-tour)

### Learn Google Maps API?
- [Google Maps Platform docs](https://developers.google.com/maps)
- [Codelabs](https://codelabs.developers.google.com/)

---

## Still have questions?

Open an issue on GitHub or contact support@petfriendly.app

We're here to help! 🐾
