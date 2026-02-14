# 🚀 Pet Friendly App - Deployment Guide

## 📋 Table of Contents
- [Pre-deployment Checklist](#pre-deployment-checklist)
- [Android Deployment](#android-deployment)
- [iOS Deployment](#ios-deployment)
- [Backend Deployment](#backend-deployment)
- [Post-deployment](#post-deployment)

---

## ✅ Pre-deployment Checklist

### 1. Code Quality
- [ ] Run tests: `flutter test`
- [ ] Check for errors: `flutter analyze`
- [ ] Format code: `flutter format .`
- [ ] Remove debug code and console.log statements
- [ ] Update version number in `pubspec.yaml`

### 2. API Keys & Configuration
- [ ] Replace all API keys with production keys
- [ ] Remove or secure debug API keys
- [ ] Update `api_config.dart` with production URLs
- [ ] Verify all API endpoints are working

### 3. Assets & Resources
- [ ] Optimize all images (compress, resize)
- [ ] Add app icon (1024x1024 PNG)
- [ ] Add splash screen
- [ ] Verify all assets are included in `pubspec.yaml`

### 4. Legal & Compliance
- [ ] Add Privacy Policy
- [ ] Add Terms of Service
- [ ] Handle permissions properly (Location, Storage)
- [ ] Comply with GDPR/PDPA if applicable

---

## 📱 Android Deployment

### 1. Configure App

#### Update `android/app/build.gradle`:
```gradle
android {
    defaultConfig {
        applicationId "com.yourcompany.petfriendly" // เปลี่ยนเป็นของคุณ
        minSdkVersion 21
        targetSdkVersion 33
        versionCode 1  // เพิ่มทีละ 1 ทุกครั้งที่อัพเดท
        versionName "1.0.0"  // Semantic versioning
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
        }
    }
}
```

### 2. Create Keystore

```bash
# สร้าง keystore (ครั้งแรกเท่านั้น)
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload

# เก็บรักษา keystore และ passwords ให้ดี!
```

### 3. Configure Signing

สร้างไฟล์ `android/key.properties`:
```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=/path/to/upload-keystore.jks
```

**⚠️ IMPORTANT:** เพิ่ม `key.properties` ใน `.gitignore`

### 4. Update `android/app/build.gradle`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
}
```

### 5. Build APK/AAB

```bash
# Build APK (สำหรับทดสอบ)
flutter build apk --release

# Build App Bundle (สำหรับ Play Store)
flutter build appbundle --release

# APK จะอยู่ที่: build/app/outputs/flutter-apk/app-release.apk
# AAB จะอยู่ที่: build/app/outputs/bundle/release/app-release.aab
```

### 6. Upload to Google Play Console

1. ไปที่ https://play.google.com/console
2. สร้างแอปใหม่
3. กรอกข้อมูล:
   - App name
   - Description (สั้น + ยาว)
   - Screenshots (ขั้นต่ำ 2 รูป)
   - Feature graphic (1024x500)
   - App icon
   - Category
   - Content rating
   - Privacy policy URL
4. Upload AAB file
5. Complete internal testing → Closed testing → Production

### 7. Generate Screenshots (Required)

ใช้ tool เช่น:
- [Fastlane Frameit](https://docs.fastlane.tools/actions/frameit/)
- [Screenshot Maker](https://www.appstorescreenshot.com/)

ขนาดที่ต้องการ:
- Phone: 1080x1920, 1080x2340
- Tablet: 2048x2732
- ขั้นต่ำ 2 รูปต่อประเภทอุปกรณ์

---

## 🍎 iOS Deployment

### 1. Prerequisites

- macOS computer
- Xcode installed (latest version)
- Apple Developer Account ($99/year)

### 2. Configure Xcode Project

```bash
# เปิด Xcode
open ios/Runner.xcworkspace

# ใน Xcode:
# 1. เลือก Runner > Signing & Capabilities
# 2. เลือก Team (Apple Developer Account)
# 3. เปลี่ยน Bundle Identifier เป็นของคุณ
# 4. Enable App Groups, Push Notifications (ถ้าใช้)
```

### 3. Update Info.plist

แก้ไข `ios/Runner/Info.plist`:
```xml
<key>CFBundleDisplayName</key>
<string>Pet Friendly</string>

<key>CFBundleShortVersionString</key>
<string>1.0.0</string>

<key>CFBundleVersion</key>
<string>1</string>
```

### 4. Add App Icon

- ใช้ [App Icon Generator](https://appicon.co/)
- Export ทุกขนาดที่ต้องการ
- ลาก-วาง ใน `ios/Runner/Assets.xcassets/AppIcon.appiconset`

### 5. Build & Archive

```bash
# Build for release
flutter build ios --release

# หรือผ่าน Xcode:
# Product > Archive
```

### 6. Upload to App Store Connect

1. เปิด Xcode Organizer (Window > Organizer)
2. เลือก Archive ที่สร้าง
3. คลิก "Distribute App"
4. เลือก "App Store Connect"
5. รอ upload เสร็จ

### 7. App Store Connect

1. ไปที่ https://appstoreconnect.apple.com
2. My Apps > + > New App
3. กรอกข้อมูล:
   - App name
   - Primary language
   - Bundle ID
   - SKU
4. เพิ่มข้อมูล:
   - Screenshots (ขั้นต่ำ 3 รูป)
   - Description
   - Keywords
   - Support URL
   - Privacy Policy URL
5. Submit for review

### 8. Screenshots Required

ขนาดสำหรับ iPhone:
- 6.7" (1290 x 2796) - iPhone 14 Pro Max
- 6.5" (1284 x 2778) - iPhone 14 Plus
- 5.5" (1242 x 2208) - iPhone 8 Plus

ขนาดสำหรับ iPad:
- 12.9" (2048 x 2732) - iPad Pro

---

## 🖥️ Backend Deployment

### Option 1: Heroku (ง่ายที่สุด)

```bash
# 1. Install Heroku CLI
npm install -g heroku

# 2. Login
heroku login

# 3. Create app
heroku create petfriendly-api

# 4. Add MongoDB addon
heroku addons:create mongolab:sandbox

# 5. Deploy
git push heroku main

# 6. Set environment variables
heroku config:set GOOGLE_MAPS_API_KEY=your_key
```

### Option 2: Railway

```bash
# 1. Install Railway CLI
npm install -g railway

# 2. Login
railway login

# 3. Initialize
railway init

# 4. Deploy
railway up

# 5. Add MongoDB
railway add mongodb
```

### Option 3: AWS EC2

```bash
# 1. Create EC2 instance (Ubuntu)
# 2. SSH into server
ssh -i key.pem ubuntu@your-ip

# 3. Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# 4. Install MongoDB
wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -
sudo apt-get install -y mongodb-org

# 5. Clone & setup
git clone https://github.com/yourrepo/backend.git
cd backend
npm install

# 6. Install PM2
npm install -g pm2
pm2 start server.js
pm2 startup
pm2 save

# 7. Setup Nginx
sudo apt install nginx
# Configure as reverse proxy
```

### Option 4: Firebase Functions

```bash
# 1. Install Firebase CLI
npm install -g firebase-tools

# 2. Login
firebase login

# 3. Initialize
firebase init functions

# 4. Write functions in functions/index.js

# 5. Deploy
firebase deploy --only functions
```

---

## 🔄 Post-deployment

### 1. Testing

- [ ] Test on real devices
- [ ] Test all features
- [ ] Test in different regions/languages
- [ ] Test with different network conditions
- [ ] Test edge cases

### 2. Monitoring

#### Setup Crashlytics (Firebase)
```dart
// main.dart
FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
```

#### Setup Analytics
```dart
// Track screen views
FirebaseAnalytics.instance.logScreenView(
  screenName: 'home',
);
```

### 3. Updates & Maintenance

```bash
# Update version
# pubspec.yaml
version: 1.0.1+2  # version+build_number

# Rebuild
flutter build appbundle --release  # Android
flutter build ios --release         # iOS

# Deploy
# Follow same upload process
```

### 4. Marketing

- [ ] Create website/landing page
- [ ] Social media accounts
- [ ] App Store Optimization (ASO)
- [ ] Press kit
- [ ] Beta testers feedback

---

## 📊 App Store Optimization (ASO)

### Keywords Research
- Use tools: App Annie, Sensor Tower
- Analyze competitors
- Include relevant Thai keywords

### Title & Description
**Android (Google Play):**
- Title: 50 chars
- Short description: 80 chars
- Full description: 4000 chars

**iOS (App Store):**
- Title: 30 chars
- Subtitle: 30 chars
- Description: 4000 chars
- Keywords: 100 chars

### Screenshots Tips
- Show key features
- Use Thai text
- Add captions
- High quality images
- Show real usage

---

## 🔐 Security Checklist

- [ ] All API keys are secure
- [ ] HTTPS only
- [ ] Input validation
- [ ] Rate limiting
- [ ] Authentication & Authorization
- [ ] Data encryption
- [ ] Secure storage (KeyChain/Keystore)
- [ ] ProGuard/R8 (Android)
- [ ] Code obfuscation

---

## 📞 Support

### Error Tracking
- Firebase Crashlytics
- Sentry
- Bugsnag

### User Feedback
- In-app feedback form
- Support email
- Social media

### Analytics
- Firebase Analytics
- Google Analytics
- Mixpanel

---

## 🎉 Launch Checklist

- [ ] App approved on both stores
- [ ] Backend deployed and stable
- [ ] Monitoring setup
- [ ] Support channels ready
- [ ] Marketing materials ready
- [ ] Press release (optional)
- [ ] Launch date announced
- [ ] Celebrate! 🎊

---

## 📚 Resources

- [Flutter Deployment Docs](https://docs.flutter.dev/deployment)
- [Google Play Console Help](https://support.google.com/googleplay/android-developer)
- [App Store Connect Help](https://developer.apple.com/app-store-connect/)
- [Fastlane for Flutter](https://docs.fastlane.tools/getting-started/cross-platform/flutter/)

---

Good luck with your deployment! 🚀
