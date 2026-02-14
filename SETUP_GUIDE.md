# คู่มือการติดตั้งและใช้งาน Pet Friendly App

## 📋 สิ่งที่ต้องเตรียม

### 1. ติดตั้ง Flutter
```bash
# macOS
brew install --cask flutter

# หรือดาวน์โหลดจาก
https://docs.flutter.dev/get-started/install
```

### 2. ตรวจสอบการติดตั้ง
```bash
flutter doctor
```

ผลลัพธ์ควรเห็นเครื่องหมาย ✓ ทั้งหมด (ยกเว้น Android toolchain หรือ Xcode ถ้าไม่ได้ใช้)

## 🔑 ขั้นตอนการขอ Google Maps API Key

### 1. เข้า Google Cloud Console
1. ไปที่ https://console.cloud.google.com/
2. สร้างโปรเจคใหม่ หรือเลือกโปรเจคที่มีอยู่

### 2. เปิดใช้งาน APIs
ไปที่ **APIs & Services > Library** แล้วเปิดใช้งาน:
- Maps SDK for Android
- Maps SDK for iOS  
- Places API
- Geocoding API (ถ้าต้องการ)

### 3. สร้าง API Key
1. ไปที่ **APIs & Services > Credentials**
2. คลิก **Create Credentials > API Key**
3. คัดลอก API Key ที่ได้

### 4. จำกัดการใช้งาน API Key (แนะนำอย่างยิ่ง!)

**สำหรับ Android:**
- Application restrictions: Android apps
- ใส่ Package name: `com.example.pet_friendly_app`
- ใส่ SHA-1 fingerprint (ได้จาก `keytool -list -v -keystore ~/.android/debug.keystore`)

**สำหรับ iOS:**
- Application restrictions: iOS apps  
- ใส่ Bundle ID: `com.example.petFriendlyApp`

**API restrictions:**
- เลือก "Restrict key"
- เลือกเฉพาะ APIs ที่จะใช้

## ⚙️ ตั้งค่าโปรเจค

### 1. ติดตั้ง Dependencies
```bash
cd pet_friendly_app
flutter pub get
```

### 2. ใส่ Google Maps API Key

**Android:**
```bash
nano android/app/src/main/AndroidManifest.xml
```

หาบรรทัด:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE"/>
```

แทนที่ `YOUR_GOOGLE_MAPS_API_KEY_HERE` ด้วย API Key จริง

**iOS:**
```bash
nano ios/Runner/Info.plist
```

หาบรรทัด:
```xml
<key>GMSApiKey</key>
<string>YOUR_GOOGLE_MAPS_API_KEY_HERE</string>
```

แทนที่ `YOUR_GOOGLE_MAPS_API_KEY_HERE` ด้วย API Key จริง

### 3. ตั้งค่า Permissions

**Android** - ไฟล์ AndroidManifest.xml มี permissions อยู่แล้ว:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

**iOS** - ไฟล์ Info.plist มี permissions อยู่แล้ว:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>
```

## 🚀 รันแอป

### รันบน Android Emulator
```bash
# สร้าง emulator (ครั้งแรก)
flutter emulators --create

# เปิด emulator
flutter emulators --launch <emulator_id>

# รันแอป
flutter run
```

### รันบน iOS Simulator (macOS only)
```bash
# เปิด simulator
open -a Simulator

# รันแอป
flutter run
```

### รันบนอุปกรณ์จริง

**Android:**
1. เปิด USB Debugging บนมือถือ
2. เสียบสายUSB เข้าคอมพิวเตอร์
3. รัน `flutter run`

**iOS:**
1. เชื่อมต่อ iPhone/iPad เข้าคอมพิวเตอร์
2. ไว้ใจอุปกรณ์
3. รัน `flutter run`

## 🔧 แก้ปัญหาที่พบบ่อย

### ปัญหา: "Flutter not found"
```bash
# เพิ่ม Flutter ใน PATH
export PATH="$PATH:`pwd`/flutter/bin"
```

### ปัญหา: "Android licenses not accepted"
```bash
flutter doctor --android-licenses
```

### ปัญหา: "CocoaPods not installed" (iOS)
```bash
sudo gem install cocoapods
cd ios
pod install
```

### ปัญหา: แผนที่ไม่แสดง
1. ตรวจสอบว่าใส่ API Key ถูกต้อง
2. ตรวจสอบว่าเปิดใช้งาน APIs ครบ
3. ตรวจสอบ API Key restrictions
4. ลองรีสตาร์ทแอป

### ปัญหา: ไม่ขออนุญาต Location
1. ตรวจสอบ AndroidManifest.xml (Android) หรือ Info.plist (iOS)
2. ลบแอปออกแล้วติดตั้งใหม่
3. ตรวจสอบ Location Services ในเครื่อง

## 📱 การใช้งานแอป

### หน้าสำรวจ
- ค้นหาสถานที่โดยพิมพ์ชื่อ
- กรองตามประเภท (คาเฟ่, ร้านอาหาร, โรงแรม)
- กรองตามสัตว์เลี้ยง (สุนัข, แมว)
- กรองตามคะแนน

### หน้าแผนที่
- ดูสถานที่บนแผนที่
- แตะ marker เพื่อดูข้อมูล
- กดปุ่มตำแหน่งปัจจุบัน
- นำทางไปยังสถานที่

### หน้ารายละเอียด
- ดูรูปภาพ
- ดูเมนู/บริการ
- อ่านรีวิว
- เขียนรีวิว
- โทรติดต่อ
- เปิดแผนที่นำทาง

## 🔄 การเชื่อมต่อกับ Backend จริง

### ตัวอย่างการสร้าง API Backend ด้วย Node.js + Express

```javascript
// server.js
const express = require('express');
const app = express();

app.get('/api/places', async (req, res) => {
  // ดึงข้อมูลจาก Database
  const places = await Place.find();
  res.json(places);
});

app.post('/api/places/:id/reviews', async (req, res) => {
  // บันทึกรีวิว
  const review = await Review.create(req.body);
  res.json(review);
});

app.listen(3000, () => {
  console.log('Server running on port 3000');
});
```

### เชื่อมต่อกับ Firebase

```dart
// pubspec.yaml
dependencies:
  firebase_core: ^2.24.0
  cloud_firestore: ^4.13.0

// main.dart
await Firebase.initializeApp();

// ดึงข้อมูล
FirebaseFirestore.instance
  .collection('places')
  .get()
  .then((snapshot) {
    // แปลงเป็น Place objects
  });
```

## 📊 การดึงข้อมูลจาก Google Places API

```dart
Future<List<Place>> searchNearby(double lat, double lng) async {
  final url = Uri.parse(
    'https://maps.googleapis.com/maps/api/place/nearbysearch/json'
    '?location=$lat,$lng'
    '&radius=5000'
    '&keyword=pet+friendly'
    '&key=$googleApiKey',
  );

  final response = await http.get(url);
  final data = json.decode(response.body);
  
  return data['results'].map((result) => 
    Place.fromGooglePlaces(result)
  ).toList();
}
```

## 🎨 การปรับแต่ง UI

### เปลี่ยนสีธีม
```dart
// main.dart
ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF6C63FF), // เปลี่ยนสีตรงนี้
  ),
)
```

### เปลี่ยนฟอนต์
```dart
// main.dart
textTheme: GoogleFonts.promptTextTheme(), // เปลี่ยนเป็นฟอนต์อื่น
```

## 🚢 Build และ Deploy

### Build APK (Android)
```bash
flutter build apk --release
# APK อยู่ที่: build/app/outputs/flutter-apk/app-release.apk
```

### Build App Bundle (Google Play)
```bash
flutter build appbundle --release
# AAB อยู่ที่: build/app/outputs/bundle/release/app-release.aab
```

### Build iOS
```bash
flutter build ios --release
# เปิด Xcode แล้ว Archive
```

## 📚 Resources เพิ่มเติม

- [Flutter Documentation](https://docs.flutter.dev/)
- [Google Maps Platform](https://developers.google.com/maps)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Material Design](https://material.io/)

## 💡 Tips

1. ใช้ Hot Reload (`r`) ขณะพัฒนาเพื่อดูการเปลี่ยนแปลงทันที
2. ใช้ Hot Restart (`R`) เมื่อเปลี่ยน State หรือ Provider
3. ใช้ Flutter DevTools เพื่อ debug
4. อย่า commit API keys ลง git
5. ใช้ Environment variables สำหรับ API keys

## 🆘 ต้องการความช่วยเหลือ?

- Discord: Flutter Community
- Stack Overflow: [flutter] tag
- GitHub Issues: สร้าง issue ในโปรเจคนี้

---

Happy Coding! 🚀
