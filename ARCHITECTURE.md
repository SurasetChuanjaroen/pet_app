# Pet Friendly App - Architecture & Technical Documentation

## 🏗️ สถาปัตยกรรมของระบบ

### Overview
```
┌─────────────────────────────────────────────────────────┐
│                    Flutter App (UI)                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌─────────┐│
│  │ Explore  │  │   Map    │  │Favorites │  │ Profile ││
│  │  Screen  │  │  Screen  │  │  Screen  │  │ Screen  ││
│  └──────────┘  └──────────┘  └──────────┘  └─────────┘│
│         │              │              │            │    │
│         └──────────────┴──────────────┴────────────┘    │
│                           │                              │
│                    ┌──────▼──────┐                      │
│                    │  Providers  │                      │
│                    │  (State)    │                      │
│                    └──────┬──────┘                      │
│                           │                              │
│                    ┌──────▼──────┐                      │
│                    │  Services   │                      │
│                    │  (API)      │                      │
│                    └──────┬──────┘                      │
└───────────────────────────┼──────────────────────────────┘
                            │
            ┌───────────────┼───────────────┐
            │               │               │
     ┌──────▼──────┐ ┌─────▼─────┐ ┌──────▼──────┐
     │   Google    │ │ Facebook  │ │  Backend    │
     │   Places    │ │    API    │ │     API     │
     │     API     │ │           │ │             │
     └─────────────┘ └───────────┘ └─────────────┘
```

## 📂 โครงสร้างโฟลเดอร์ (แบบละเอียด)

```
pet_friendly_app/
│
├── lib/
│   ├── main.dart                       # Entry point, ตั้งค่า Provider
│   │
│   ├── models/                         # Data Models
│   │   └── place.dart                  # Place, Review, MenuItem, Location, Contact
│   │
│   ├── providers/                      # State Management (Provider)
│   │   ├── place_provider.dart        # จัดการ state ของ places
│   │   └── filter_provider.dart       # จัดการ state ของ filters
│   │
│   ├── services/                       # Business Logic & API Calls
│   │   └── places_service.dart        # ดึงข้อมูลจาก APIs
│   │
│   ├── screens/                        # หน้าจอต่างๆ
│   │   ├── home_screen.dart           # Bottom navigation
│   │   ├── explore_screen.dart        # รายการสถานที่ + search + filter
│   │   ├── map_screen.dart            # แผนที่
│   │   ├── place_detail_screen.dart   # รายละเอียดสถานที่
│   │   ├── favorites_screen.dart      # รายการโปรด
│   │   └── profile_screen.dart        # โปรไฟล์ผู้ใช้
│   │
│   └── widgets/                        # Reusable Components
│       ├── place_card.dart            # การ์ดแสดงสถานที่
│       ├── search_bar_widget.dart     # Search bar
│       ├── filter_chips.dart          # Filter chips
│       ├── photo_gallery.dart         # Image carousel
│       ├── menu_section.dart          # แสดงเมนู
│       └── review_section.dart        # แสดงและเขียนรีวิว
│
├── android/                            # Android specific files
│   └── app/src/main/
│       └── AndroidManifest.xml        # Permissions, API Keys
│
├── ios/                                # iOS specific files
│   └── Runner/
│       └── Info.plist                 # Permissions, API Keys
│
├── assets/                             # Static assets
│   ├── images/
│   └── icons/
│
├── pubspec.yaml                        # Dependencies
├── README.md                           # Documentation
├── SETUP_GUIDE.md                     # Setup instructions
└── .gitignore                         # Git ignore rules
```

## 🔄 Data Flow

### 1. แสดงรายการสถานที่
```
User Opens App
    │
    ▼
ExploreScreen.initState()
    │
    ▼
PlaceProvider.fetchPlaces()
    │
    ▼
PlacesService.fetchPlaces()
    │
    ▼
[Google Places API / Backend API]
    │
    ▼
Parse JSON → Place objects
    │
    ▼
PlaceProvider.notifyListeners()
    │
    ▼
UI Updates (Consumer rebuilds)
    │
    ▼
Display PlaceCard widgets
```

### 2. ค้นหาและกรอง
```
User Types in Search
    │
    ▼
SearchBarWidget.onChanged()
    │
    ▼
PlaceProvider.searchPlaces(query)
    │
    ▼
Filter _allPlaces by query
    │
    ▼
Update _filteredPlaces
    │
    ▼
notifyListeners()
    │
    ▼
UI shows filtered results
```

### 3. เขียนรีวิว
```
User Taps "เขียนรีวิว"
    │
    ▼
Show Dialog with Rating + Comment
    │
    ▼
User Submits
    │
    ▼
PlaceProvider.addReview(placeId, review)
    │
    ▼
PlacesService.addReview() → API Call
    │
    ▼
Update local state
    │
    ▼
notifyListeners()
    │
    ▼
UI shows new review
```

## 🎯 State Management (Provider Pattern)

### PlaceProvider
**รับผิดชอบ:**
- เก็บ state ของ places ทั้งหมด
- จัดการการ fetch ข้อมูล
- จัดการการค้นหาและกรอง
- จัดการการเลือกสถานที่

**State Variables:**
```dart
List<Place> _allPlaces          // ข้อมูลทั้งหมด
List<Place> _filteredPlaces     // ข้อมูลหลังกรอง
Place? _selectedPlace           // สถานที่ที่เลือก
bool _isLoading                 // สถานะการโหลด
String? _error                  // ข้อผิดพลาด
```

**Methods:**
```dart
fetchPlaces()                   // ดึงข้อมูลทั้งหมด
searchNearby(lat, lng)         // ค้นหาใกล้เคียง
filterPlaces(filters)          // กรองข้อมูล
searchPlaces(query)            // ค้นหาด้วยคำค้น
selectPlace(place)             // เลือกสถานที่
addReview(placeId, review)     // เพิ่มรีวิว
```

### FilterProvider
**รับผิดชอบ:**
- เก็บ state ของ filters
- จัดการการเปลี่ยนแปลง filters

**State Variables:**
```dart
String? _selectedCategory       // ประเภทที่เลือก
List<String> _selectedPetTypes  // สัตว์เลี้ยงที่เลือก
double _minRating              // คะแนนขั้นต่ำ
double _maxDistance            // ระยะทางสูงสุด
```

## 🔌 API Integration

### Google Places API

**Endpoints ที่ใช้:**
1. **Nearby Search**
   ```
   GET https://maps.googleapis.com/maps/api/place/nearbysearch/json
   Parameters:
   - location: lat,lng
   - radius: 5000 (meters)
   - keyword: pet friendly
   - key: API_KEY
   ```

2. **Place Details**
   ```
   GET https://maps.googleapis.com/maps/api/place/details/json
   Parameters:
   - place_id: PLACE_ID
   - key: API_KEY
   ```

3. **Place Photos**
   ```
   GET https://maps.googleapis.com/maps/api/place/photo
   Parameters:
   - maxwidth: 400
   - photo_reference: PHOTO_REF
   - key: API_KEY
   ```

### Backend API (ถ้ามี)

**Endpoints แนะนำ:**
```
GET    /api/places              # ดึงรายการสถานที่
GET    /api/places/:id          # รายละเอียดสถานที่
POST   /api/places/:id/reviews  # เพิ่มรีวิว
GET    /api/places/nearby       # ค้นหาใกล้เคียง
POST   /api/places/:id/favorite # บันทึกโปรด
DELETE /api/places/:id/favorite # ลบจากโปรด
```

**Request/Response Format:**
```json
// GET /api/places
{
  "success": true,
  "data": [
    {
      "id": "1",
      "name": "Puppy Café",
      "category": "คาเฟ่",
      "petTypes": ["สุนัข", "แมว"],
      "location": {
        "lat": 13.7563,
        "lng": 100.5018,
        "address": "123 สุขุมวิท 55"
      },
      "rating": 4.5,
      "photos": ["url1", "url2"]
    }
  ]
}
```

## 🗺️ Google Maps Integration

### Setup
```dart
GoogleMap(
  initialCameraPosition: _initialPosition,
  markers: _markers,              // Set of Marker
  myLocationEnabled: true,        // แสดงตำแหน่งผู้ใช้
  myLocationButtonEnabled: true,  // ปุ่มไปตำแหน่งผู้ใช้
  onMapCreated: (controller) {
    _mapController = controller;
  },
)
```

### Markers
```dart
Marker(
  markerId: MarkerId(place.id),
  position: LatLng(place.location.lat, place.location.lng),
  infoWindow: InfoWindow(
    title: place.name,
    snippet: place.category,
  ),
  icon: BitmapDescriptor.defaultMarkerWithHue(color),
  onTap: () => _selectPlace(place),
)
```

### Get Current Location
```dart
Position position = await Geolocator.getCurrentPosition(
  desiredAccuracy: LocationAccuracy.high,
);

_mapController.animateCamera(
  CameraUpdate.newLatLng(
    LatLng(position.latitude, position.longitude),
  ),
);
```

## 📊 Data Models

### Place Model
```dart
class Place {
  final String id;
  final String name;
  final String category;
  final List<String> petTypes;
  final PlaceLocation location;
  final PlaceContact contact;
  final List<MenuItem> menu;
  final List<String> services;
  final List<String> photos;
  final double rating;
  final List<Review> reviews;
  final Map<String, String>? openingHours;
  final DateTime lastUpdated;
  final List<String> dataSources;
}
```

**การแปลงข้อมูล:**
- `Place.fromJson(json)` - JSON → Object
- `place.toJson()` - Object → JSON
- `Place.fromGooglePlaces(result)` - Google Places API → Object

## 🔐 Security Best Practices

### API Key Security
1. **ไม่ commit API keys ลง git**
   ```gitignore
   **/AndroidManifest.xml
   **/Info.plist
   ```

2. **ใช้ Environment Variables**
   ```dart
   // lib/config/env.dart
   class Env {
     static const googleMapsApiKey = 
       String.fromEnvironment('GOOGLE_MAPS_KEY');
   }
   ```

3. **Restrict API Keys**
   - จำกัดตาม Application (package name/bundle ID)
   - จำกัดตาม APIs ที่ใช้
   - ตั้ง Quotas

### Data Validation
```dart
// ตรวจสอบข้อมูลก่อน save
bool validateReview(Review review) {
  return review.comment.isNotEmpty && 
         review.rating >= 1 && 
         review.rating <= 5;
}
```

## 🚀 Performance Optimization

### 1. Image Loading
```dart
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => Shimmer(...),
  memCacheWidth: 800,  // จำกัดขนาดใน memory
  maxHeightDiskCache: 600,
)
```

### 2. List Performance
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return PlaceCard(place: items[index]);
  },
  // ใช้ builder แทน ListView children
)
```

### 3. State Management
```dart
// ใช้ const constructors เมื่อเป็นไปได้
const Text('Hello')

// ใช้ Selector แทน Consumer เมื่อต้องการเฉพาะบาง property
Selector<PlaceProvider, bool>(
  selector: (_, provider) => provider.isLoading,
  builder: (_, isLoading, __) {
    return isLoading ? Loading() : Content();
  },
)
```

## 🧪 Testing Strategy

### Unit Tests
```dart
test('PlaceProvider filters places correctly', () {
  final provider = PlaceProvider();
  provider.filterPlaces(category: 'คาเฟ่');
  
  expect(
    provider.filteredPlaces.every((p) => p.category == 'คาเฟ่'),
    true,
  );
});
```

### Widget Tests
```dart
testWidgets('PlaceCard displays place name', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: PlaceCard(place: testPlace, onTap: () {}),
    ),
  );
  
  expect(find.text(testPlace.name), findsOneWidget);
});
```

### Integration Tests
```dart
testWidgets('Search filters places', (tester) async {
  await tester.pumpWidget(MyApp());
  
  await tester.enterText(
    find.byType(TextField),
    'Cafe',
  );
  
  await tester.pump();
  
  expect(find.text('Puppy Café'), findsOneWidget);
});
```

## 📈 Monitoring & Analytics

### Firebase Analytics (แนะนำ)
```dart
// Track screen views
FirebaseAnalytics.instance.logScreenView(
  screenName: 'place_detail',
  screenClass: 'PlaceDetailScreen',
);

// Track events
FirebaseAnalytics.instance.logEvent(
  name: 'place_viewed',
  parameters: {
    'place_id': place.id,
    'category': place.category,
  },
);
```

### Error Tracking (Sentry/Crashlytics)
```dart
try {
  await fetchPlaces();
} catch (e, stackTrace) {
  // Log to error tracking service
  Sentry.captureException(e, stackTrace: stackTrace);
  
  // Show user-friendly error
  _error = 'ไม่สามารถโหลดข้อมูลได้';
  notifyListeners();
}
```

## 🔄 Future Enhancements

### Phase 1 - Core Features
- ✅ Browse places
- ✅ Search and filter
- ✅ Map view
- ✅ Place details
- ✅ Reviews

### Phase 2 - User Features
- [ ] User authentication
- [ ] Favorites (with backend)
- [ ] User profiles
- [ ] Photo uploads

### Phase 3 - Advanced Features
- [ ] Real-time data sync
- [ ] Push notifications
- [ ] Booking system
- [ ] AI recommendations
- [ ] Social features

### Phase 4 - Business Features
- [ ] Business dashboard
- [ ] Analytics
- [ ] Promotions
- [ ] Paid listings

---

This architecture is designed to be:
- **Scalable** - Easy to add new features
- **Maintainable** - Clear separation of concerns
- **Testable** - Loose coupling between components
- **Performance-focused** - Optimized for mobile
