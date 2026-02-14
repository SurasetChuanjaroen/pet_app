# Pet Friendly App 🐾

แอปพลิเคชัน Mobile สำหรับค้นหาและรวบรวมข้อมูลสถานที่ Pet Friendly ในประเทศไทย พัฒนาด้วย Flutter

## ✨ ฟีเจอร์หลัก

- 🔍 **ค้นหาและกรอง** - ค้นหาสถานที่ตามประเภท สัตว์เลี้ยง และระยะทาง
- 🗺️ **แผนที่** - แสดงสถานที่บนแผนที่พร้อมนำทาง
- ⭐ **รีวิวและเรตติ้ง** - อ่านและเขียนรีวิว
- 📋 **แสดงเมนู/บริการ** - ดูเมนูและบริการของร้าน (ไม่มีระบบซื้อขาย)
- 📍 **ตำแหน่งปัจจุบัน** - ค้นหาสถานที่ใกล้เคียง
- 💾 **รายการโปรด** - บันทึกสถานที่ที่ชอบ
- 🔄 **ดึงข้อมูลอัตโนมัติ** - จาก Google Places และ Social Media

## 📱 Screenshot

```
[หน้าสำรวจ]  [หน้าแผนที่]  [รายละเอียดร้าน]  [รีวิว]
```

## 🛠️ เทคโนโลยีที่ใช้

- **Framework**: Flutter 3.0+
- **State Management**: Provider
- **Maps**: Google Maps Flutter
- **HTTP Client**: Dio, HTTP
- **UI Components**: 
  - google_fonts
  - cached_network_image
  - flutter_rating_bar
  - smooth_page_indicator
- **Location**: Geolocator, Geocoding

## 📦 การติดตั้ง

### ความต้องการระบบ

- Flutter SDK 3.0.0 หรือสูงกว่า
- Dart SDK 3.0.0 หรือสูงกว่า
- Android Studio / Xcode (สำหรับ iOS)
- Google Maps API Key

### ขั้นตอนการติดตั้ง

1. **Clone โปรเจค**
```bash
git clone https://github.com/your-username/pet_friendly_app.git
cd pet_friendly_app
```

2. **ติดตั้ง Dependencies**
```bash
flutter pub get
```

3. **ตั้งค่า Google Maps API Key**

**สำหรับ Android:**
- แก้ไขไฟล์ `android/app/src/main/AndroidManifest.xml`
- แทนที่ `YOUR_GOOGLE_MAPS_API_KEY_HERE` ด้วย API Key ของคุณ

**สำหรับ iOS:**
- แก้ไขไฟล์ `ios/Runner/Info.plist`
- แทนที่ `YOUR_GOOGLE_MAPS_API_KEY_HERE` ด้วย API Key ของคุณ

4. **รันแอป**
```bash
# รันบน Android
flutter run

# รันบน iOS
flutter run
```

## 🔑 การขอ Google Maps API Key

1. ไปที่ [Google Cloud Console](https://console.cloud.google.com/)
2. สร้างโปรเจคใหม่หรือเลือกโปรเจคที่มีอยู่
3. เปิดใช้งาน APIs:
   - Maps SDK for Android
   - Maps SDK for iOS
   - Places API
4. สร้าง API Key ในส่วน Credentials
5. จำกัดการใช้งาน API Key (แนะนำ):
   - Application restrictions: Android apps / iOS apps
   - API restrictions: เลือก APIs ที่ต้องการใช้

## 📁 โครงสร้างโปรเจค

```
lib/
├── main.dart                    # Entry point
├── models/                      # Data models
│   └── place.dart              # Place, Review, MenuItem models
├── providers/                   # State management
│   ├── place_provider.dart     # Places state
│   └── filter_provider.dart    # Filter state
├── screens/                     # Screens
│   ├── home_screen.dart        # Main screen with bottom nav
│   ├── explore_screen.dart     # Browse places
│   ├── map_screen.dart         # Map view
│   ├── place_detail_screen.dart # Place details
│   ├── favorites_screen.dart   # Saved places
│   └── profile_screen.dart     # User profile
├── widgets/                     # Reusable widgets
│   ├── place_card.dart         # Place list item
│   ├── search_bar_widget.dart  # Search bar
│   ├── filter_chips.dart       # Filter chips
│   ├── photo_gallery.dart      # Photo carousel
│   ├── menu_section.dart       # Menu display
│   └── review_section.dart     # Reviews display
└── services/                    # API services
    └── places_service.dart     # Places API calls
```

## 🔌 การเชื่อมต่อ Backend

### Google Places API

แก้ไขไฟล์ `lib/services/places_service.dart`:

```dart
static const String googleApiKey = 'YOUR_GOOGLE_PLACES_API_KEY';
```

### Custom Backend API

ถ้าคุณมี Backend เป็นของตัวเอง:

```dart
static const String baseUrl = 'https://your-api.com/api';

// ตัวอย่างการเรียก API
Future<List<Place>> fetchPlaces() async {
  final response = await http.get(
    Uri.parse('$baseUrl/places'),
  );
  
  if (response.statusCode == 200) {
    final List<dynamic> jsonData = json.decode(response.body);
    return jsonData.map((json) => Place.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load places');
  }
}
```

## 📊 ข้อมูลตัวอย่าง (Mock Data)

แอปมี Mock Data ให้ทดสอบอยู่แล้ว 3 สถานที่:
- Puppy Café Bangkok (คาเฟ่)
- Pet Paradise Restaurant (ร้านอาหาร)
- Paws & Relax Hotel (โรงแรม)

## 🚀 การพัฒนาต่อ

### ฟีเจอร์ที่แนะนำเพิ่มเติม

1. **Authentication** - ระบบ Login/Register
2. **Favorites** - บันทึกสถานที่โปรด (ต่อกับ Backend)
3. **Social Media Integration** - ดึงข้อมูลจาก Facebook/Instagram API
4. **Push Notifications** - แจ้งเตือนโปรโมชั่น
5. **AI Recommendations** - แนะนำสถานที่ตามความชอบ
6. **Booking System** - จองโต๊ะ/ห้องพัก
7. **User Profiles** - จัดการโปรไฟล์และสัตว์เลี้ยง
8. **Photo Upload** - อัพโหลดรูปภาพในรีวิว

### การเชื่อมต่อกับ Backend จริง

1. สร้าง Backend API (Node.js, Python, etc.)
2. ตั้งค่า Database (Firebase, PostgreSQL, MongoDB)
3. แก้ไข `PlacesService` ให้เรียก API จริง
4. เพิ่ม Authentication
5. เชื่อมต่อกับ Google Places API และ Social Media APIs

## 🧪 การทดสอบ

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📦 Build สำหรับ Production

### Android (APK)
```bash
flutter build apk --release
```

### Android (App Bundle)
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 🤝 การมีส่วนร่วม

1. Fork โปรเจค
2. สร้าง Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit การเปลี่ยนแปลง (`git commit -m 'Add some AmazingFeature'`)
4. Push ไปยัง Branch (`git push origin feature/AmazingFeature`)
5. เปิด Pull Request

## 📄 License

This project is licensed under the MIT License

## 👥 ผู้พัฒนา

- Your Name - [@yourhandle](https://twitter.com/yourhandle)

## 📞 ติดต่อ

- Email: your.email@example.com
- Website: https://yourwebsite.com

## 🙏 เครดิต

- Google Maps Platform
- Flutter Team
- ไอคอนจาก Material Design Icons
- ฟอนต์ Prompt จาก Google Fonts

---

Made with ❤️ and Flutter
