import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place.dart';

class PlacesService {
  // Replace with your actual API endpoints
  static const String baseUrl = 'https://your-api.com/api';
  static const String googleApiKey = 'YOUR_GOOGLE_PLACES_API_KEY';

  // Fetch all places
  Future<List<Place>> fetchPlaces() async {
    // For demo purposes, return mock data
    return _getMockPlaces();
    
    /* Uncomment when you have real API
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/places'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Place.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load places');
      }
    } catch (e) {
      throw Exception('Error fetching places: $e');
    }
    */
  }

  // Search nearby places using Google Places API
  Future<List<Place>> searchNearby(double lat, double lng,
      {double radius = 5000}) async {
    // For demo, return filtered mock data
    return _getMockPlaces();

    /* Uncomment when using real Google Places API
    try {
      final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/place/nearbysearch/json'
        '?location=$lat,$lng'
        '&radius=$radius'
        '&keyword=pet+friendly'
        '&key=$googleApiKey',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];
        
        // Convert Google Places results to our Place model
        return results.map((result) {
          return Place(
            id: result['place_id'],
            name: result['name'],
            category: _inferCategory(result['types']),
            petTypes: ['สุนัข', 'แมว'], // Default
            location: PlaceLocation(
              lat: result['geometry']['location']['lat'],
              lng: result['geometry']['location']['lng'],
              address: result['vicinity'] ?? '',
            ),
            contact: PlaceContact(),
            menu: [],
            services: [],
            photos: result['photos'] != null
                ? [_getPhotoUrl(result['photos'][0]['photo_reference'])]
                : [],
            rating: (result['rating'] ?? 0.0).toDouble(),
            reviews: [],
            lastUpdated: DateTime.now(),
            dataSources: ['google'],
          );
        }).toList();
      } else {
        throw Exception('Failed to search nearby places');
      }
    } catch (e) {
      throw Exception('Error searching nearby: $e');
    }
    */
  }

  // Get place details
  Future<Place?> getPlaceDetails(String placeId) async {
    try {
      final places = await fetchPlaces();
      return places.firstWhere((p) => p.id == placeId);
    } catch (e) {
      throw Exception('Error fetching place details: $e');
    }
  }

  // Add review
  Future<void> addReview(String placeId, Review review) async {
    // Implement API call to save review
    /* Example:
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/places/$placeId/reviews'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(review.toJson()),
      );

      if (response.statusCode != 201) {
        throw Exception('Failed to add review');
      }
    } catch (e) {
      throw Exception('Error adding review: $e');
    }
    */
  }

  String _getPhotoUrl(String photoReference) {
    return 'https://maps.googleapis.com/maps/api/place/photo'
        '?maxwidth=400'
        '&photo_reference=$photoReference'
        '&key=$googleApiKey';
  }

  String _inferCategory(List<dynamic> types) {
    if (types.contains('cafe')) return 'คาเฟ่';
    if (types.contains('restaurant')) return 'ร้านอาหาร';
    if (types.contains('lodging')) return 'โรงแรม';
    return 'อื่นๆ';
  }

  // Mock data for development
  List<Place> _getMockPlaces() {
    return [
      Place(
        id: '1',
        name: 'Puppy Café Bangkok',
        category: 'คาเฟ่',
        petTypes: ['สุนัข', 'แมว'],
        location: PlaceLocation(
          lat: 13.7563,
          lng: 100.5018,
          address: '123 สุขุมวิท 55 กรุงเทพฯ 10110',
        ),
        contact: PlaceContact(
          phone: '02-123-4567',
          facebook: 'puppycafebkk',
          instagram: '@puppycafebkk',
          website: 'https://puppycafe.com',
        ),
        menu: [
          MenuItem(
            name: 'Americano',
            description: 'กาแฟอเมริกาโน่',
            imageUrl: 'https://via.placeholder.com/300x200',
            price: 80,
          ),
          MenuItem(
            name: 'Puppy Cake',
            description: 'เค้กสำหรับสุนัข',
            imageUrl: 'https://via.placeholder.com/300x200',
            price: 120,
          ),
        ],
        services: ['Wi-Fi ฟรี', 'ที่จอดรถ', 'สนามเล่นสำหรับสุนัข'],
        photos: [
          'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800',
          'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?w=800',
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800',
        ],
        rating: 4.5,
        reviews: [
          Review(
            userId: 'user1',
            userName: 'สมชาย ใจดี',
            rating: 5,
            comment: 'บรรยากาศดีมาก น้องหมาชอบมากๆ',
            date: DateTime.now().subtract(const Duration(days: 2)),
          ),
          Review(
            userId: 'user2',
            userName: 'สมหญิง รักสุนัข',
            rating: 4,
            comment: 'อาหารอร่อย เจ้าของใจดี',
            date: DateTime.now().subtract(const Duration(days: 5)),
          ),
        ],
        openingHours: {
          'Monday': '10:00-20:00',
          'Tuesday': '10:00-20:00',
          'Wednesday': '10:00-20:00',
          'Thursday': '10:00-20:00',
          'Friday': '10:00-21:00',
          'Saturday': '09:00-21:00',
          'Sunday': '09:00-21:00',
        },
        lastUpdated: DateTime.now(),
        dataSources: ['google', 'facebook'],
      ),
      Place(
        id: '2',
        name: 'Pet Paradise Restaurant',
        category: 'ร้านอาหาร',
        petTypes: ['สุนัข'],
        location: PlaceLocation(
          lat: 13.7465,
          lng: 100.5345,
          address: '456 ถนนพระราม 4 ปทุมวัน กรุงเทพฯ 10330',
        ),
        contact: PlaceContact(
          phone: '02-234-5678',
          instagram: '@petparadisebkk',
        ),
        menu: [
          MenuItem(
            name: 'Steak',
            description: 'สเต็กเนื้อย่าง',
            imageUrl: 'https://via.placeholder.com/300x200',
            price: 350,
          ),
        ],
        services: ['ที่จอดรถ', 'รับจัดปาร์ตี้'],
        photos: [
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
          'https://images.unsplash.com/photo-1552566626-52f8b828add9?w=800',
        ],
        rating: 4.2,
        reviews: [
          Review(
            userId: 'user3',
            userName: 'ปิยะ สุขสันต์',
            rating: 4,
            comment: 'อาหารอร่อย แต่ที่นั่งน้อยไปหน่อย',
            date: DateTime.now().subtract(const Duration(days: 1)),
          ),
        ],
        openingHours: {
          'Monday': '11:00-22:00',
          'Tuesday': '11:00-22:00',
          'Wednesday': '11:00-22:00',
          'Thursday': '11:00-22:00',
          'Friday': '11:00-23:00',
          'Saturday': '10:00-23:00',
          'Sunday': '10:00-22:00',
        },
        lastUpdated: DateTime.now(),
        dataSources: ['google'],
      ),
      Place(
        id: '3',
        name: 'Paws & Relax Hotel',
        category: 'โรงแรม',
        petTypes: ['สุนัข', 'แมว'],
        location: PlaceLocation(
          lat: 13.7308,
          lng: 100.5418,
          address: '789 ถนนสาทร บางรัก กรุงเทพฯ 10500',
        ),
        contact: PlaceContact(
          phone: '02-345-6789',
          facebook: 'pawsrelaxhotel',
          instagram: '@pawsrelaxhotel',
          website: 'https://pawsrelax.com',
        ),
        menu: [],
        services: ['บริการดูแลสัตว์เลี้ยง', 'สระว่ายน้ำ', 'สปา', 'ห้องอาหาร'],
        photos: [
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800',
        ],
        rating: 4.8,
        reviews: [
          Review(
            userId: 'user4',
            userName: 'นภา ท่องเที่ยว',
            rating: 5,
            comment: 'โรงแรมสวยมาก พนักงานดูแลน้องหมาดีเยี่ยม',
            date: DateTime.now().subtract(const Duration(days: 7)),
          ),
          Review(
            userId: 'user5',
            userName: 'วิชัย พักผ่อน',
            rating: 5,
            comment: 'ห้องพักสะอาด บริการดีมาก',
            date: DateTime.now().subtract(const Duration(days: 10)),
          ),
        ],
        openingHours: {
          'Monday': '24 ชั่วโมง',
          'Tuesday': '24 ชั่วโมง',
          'Wednesday': '24 ชั่วโมง',
          'Thursday': '24 ชั่วโมง',
          'Friday': '24 ชั่วโมง',
          'Saturday': '24 ชั่วโมง',
          'Sunday': '24 ชั่วโมง',
        },
        lastUpdated: DateTime.now(),
        dataSources: ['google', 'facebook', 'instagram'],
      ),
    ];
  }
}
