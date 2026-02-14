import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/place.dart';
import '../config/api_config.dart';

/// Advanced API Service with error handling, retry logic, and caching
class AdvancedApiService {
  final http.Client _client;
  final Duration _timeout = const Duration(seconds: 30);
  final int _maxRetries = 3;
  final Map<String, CachedResponse> _cache = {};

  AdvancedApiService({http.Client? client}) 
      : _client = client ?? http.Client();

  // ==========================================
  // Google Places API Integration
  // ==========================================

  /// ค้นหาสถานที่ใกล้เคียงด้วย Google Places API
  Future<List<Place>> searchNearbyPlaces({
    required double lat,
    required double lng,
    double radius = 5000,
    String keyword = 'pet friendly',
  }) async {
    final url = Uri.parse(
      '${ApiConfig.placesNearbySearch}'
      '?location=$lat,$lng'
      '&radius=$radius'
      '&keyword=$keyword'
      '&key=${ApiConfig.googlePlacesApiKey}',
    );

    try {
      final response = await _getWithRetry(url);
      final data = json.decode(response.body);

      if (data['status'] == 'OK') {
        final List results = data['results'] ?? [];
        return results.map((result) => _parsePlaceFromGoogle(result)).toList();
      } else {
        throw ApiException('Google Places API error: ${data['status']}');
      }
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// ดึงรายละเอียดสถานที่จาก Google Places
  Future<Place?> getPlaceDetails(String placeId) async {
    final url = Uri.parse(
      '${ApiConfig.placesDetails}'
      '?place_id=$placeId'
      '&fields=name,formatted_address,geometry,photos,rating,reviews,opening_hours,formatted_phone_number,website'
      '&key=${ApiConfig.googlePlacesApiKey}',
    );

    try {
      final response = await _getWithRetry(url);
      final data = json.decode(response.body);

      if (data['status'] == 'OK') {
        return _parsePlaceFromGoogle(data['result']);
      }
      return null;
    } catch (e) {
      print('Error getting place details: $e');
      return null;
    }
  }

  Place _parsePlaceFromGoogle(Map<String, dynamic> result) {
    return Place(
      id: result['place_id'] ?? '',
      name: result['name'] ?? '',
      category: _inferCategory(result['types'] ?? []),
      petTypes: ['สุนัข', 'แมว'], // Default, จะต้องตรวจสอบเพิ่มเติม
      location: PlaceLocation(
        lat: result['geometry']['location']['lat'],
        lng: result['geometry']['location']['lng'],
        address: result['formatted_address'] ?? result['vicinity'] ?? '',
      ),
      contact: PlaceContact(
        phone: result['formatted_phone_number'],
        website: result['website'],
      ),
      menu: [],
      services: [],
      photos: _extractPhotos(result['photos']),
      rating: (result['rating'] ?? 0.0).toDouble(),
      reviews: _extractReviews(result['reviews']),
      openingHours: _extractOpeningHours(result['opening_hours']),
      lastUpdated: DateTime.now(),
      dataSources: ['google'],
    );
  }

  List<String> _extractPhotos(List<dynamic>? photos) {
    if (photos == null) return [];
    return photos
        .take(5)
        .map((photo) => ApiConfig.getPhotoUrl(photo['photo_reference']))
        .toList();
  }

  List<Review> _extractReviews(List<dynamic>? reviews) {
    if (reviews == null) return [];
    return reviews.map((review) {
      return Review(
        userId: review['author_name'] ?? '',
        userName: review['author_name'] ?? 'Anonymous',
        rating: (review['rating'] ?? 0.0).toDouble(),
        comment: review['text'] ?? '',
        date: DateTime.fromMillisecondsSinceEpoch(
          (review['time'] ?? 0) * 1000,
        ),
      );
    }).toList();
  }

  Map<String, String>? _extractOpeningHours(Map<String, dynamic>? hours) {
    if (hours == null || hours['weekday_text'] == null) return null;
    
    final Map<String, String> result = {};
    final List<String> weekdayText = List<String>.from(hours['weekday_text']);
    
    for (var i = 0; i < weekdayText.length; i++) {
      final parts = weekdayText[i].split(': ');
      if (parts.length == 2) {
        result[parts[0]] = parts[1];
      }
    }
    return result;
  }

  String _inferCategory(List<dynamic> types) {
    if (types.contains('cafe')) return 'คาเฟ่';
    if (types.contains('restaurant')) return 'ร้านอาหาร';
    if (types.contains('lodging')) return 'โรงแรม';
    if (types.contains('spa')) return 'สปา';
    return 'อื่นๆ';
  }

  // ==========================================
  // Backend API Integration
  // ==========================================

  /// ดึงรายการสถานที่จาก Backend
  Future<List<Place>> fetchPlacesFromBackend({
    String? category,
    String? petType,
    double? minRating,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = {
      if (category != null) 'category': category,
      if (petType != null) 'petType': petType,
      if (minRating != null) 'minRating': minRating.toString(),
      'page': page.toString(),
      'limit': limit.toString(),
    };

    final url = Uri.parse('${ApiConfig.backendBaseUrl}/places')
        .replace(queryParameters: queryParams);

    try {
      final response = await _getWithRetry(
        url,
        headers: ApiConfig.backendHeaders,
      );

      final data = json.decode(response.body);

      if (data['success'] == true) {
        final List places = data['data'] ?? [];
        return places.map((json) => Place.fromJson(json)).toList();
      } else {
        throw ApiException(data['error'] ?? 'Unknown error');
      }
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// เพิ่มรีวิวผ่าน Backend
  Future<void> addReviewToBackend(String placeId, Review review) async {
    final url = Uri.parse(
      '${ApiConfig.backendBaseUrl}/places/$placeId/reviews',
    );

    try {
      final response = await http
          .post(
            url,
            headers: ApiConfig.backendHeaders,
            body: json.encode(review.toJson()),
          )
          .timeout(_timeout);

      final data = json.decode(response.body);

      if (response.statusCode != 201 || data['success'] != true) {
        throw ApiException(data['error'] ?? 'Failed to add review');
      }
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================================
  // Facebook API Integration
  // ==========================================

  /// ดึงข้อมูลจาก Facebook Page
  Future<Map<String, dynamic>?> fetchFacebookPageData(String pageId) async {
    final url = Uri.parse(ApiConfig.getFacebookPageUrl(pageId));

    try {
      final response = await _getWithRetry(url);
      return json.decode(response.body);
    } catch (e) {
      print('Error fetching Facebook data: $e');
      return null;
    }
  }

  // ==========================================
  // Instagram API Integration
  // ==========================================

  /// ดึงข้อมูลจาก Instagram Profile
  Future<Map<String, dynamic>?> fetchInstagramProfile(String userId) async {
    final url = Uri.parse(ApiConfig.getInstagramProfileUrl(userId));

    try {
      final response = await _getWithRetry(url);
      return json.decode(response.body);
    } catch (e) {
      print('Error fetching Instagram data: $e');
      return null;
    }
  }

  // ==========================================
  // Helper Methods
  // ==========================================

  /// GET request with retry logic
  Future<http.Response> _getWithRetry(
    Uri url, {
    Map<String, String>? headers,
    bool useCache = true,
  }) async {
    // Check cache first
    if (useCache) {
      final cached = _getCached(url.toString());
      if (cached != null) {
        return http.Response(cached.body, cached.statusCode);
      }
    }

    int retries = 0;
    Exception? lastException;

    while (retries < _maxRetries) {
      try {
        final response = await _client
            .get(url, headers: headers)
            .timeout(_timeout);

        if (response.statusCode == 200) {
          // Cache successful response
          if (useCache) {
            _cacheResponse(url.toString(), response);
          }
          return response;
        } else if (response.statusCode >= 400 && response.statusCode < 500) {
          // Client error - don't retry
          throw ApiException(
            'Request failed with status: ${response.statusCode}',
          );
        }

        // Server error - retry
        lastException = ApiException(
          'Server error: ${response.statusCode}',
        );
      } on SocketException catch (e) {
        lastException = NetworkException('No internet connection: $e');
      } on TimeoutException catch (e) {
        lastException = TimeoutException('Request timeout: $e');
      } on Exception catch (e) {
        lastException = e;
      }

      retries++;
      if (retries < _maxRetries) {
        // Exponential backoff
        await Future.delayed(Duration(seconds: retries * 2));
      }
    }

    throw lastException ?? ApiException('Request failed after $retries retries');
  }

  /// Cache response
  void _cacheResponse(String url, http.Response response) {
    _cache[url] = CachedResponse(
      body: response.body,
      statusCode: response.statusCode,
      timestamp: DateTime.now(),
    );
  }

  /// Get cached response
  CachedResponse? _getCached(String url) {
    final cached = _cache[url];
    if (cached == null) return null;

    // Check if cache is still valid (5 minutes)
    if (DateTime.now().difference(cached.timestamp).inMinutes > 5) {
      _cache.remove(url);
      return null;
    }

    return cached;
  }

  /// Clear cache
  void clearCache() {
    _cache.clear();
  }

  /// Handle errors
  Exception _handleError(dynamic error) {
    if (error is ApiException) return error;
    if (error is NetworkException) return error;
    if (error is TimeoutException) return error;
    if (error is SocketException) {
      return NetworkException('No internet connection');
    }
    return ApiException('Unknown error: $error');
  }

  /// Dispose
  void dispose() {
    _client.close();
  }
}

// ==========================================
// Custom Exceptions
// ==========================================

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  
  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
  
  @override
  String toString() => message;
}

class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);
  
  @override
  String toString() => message;
}

// ==========================================
// Cache Model
// ==========================================

class CachedResponse {
  final String body;
  final int statusCode;
  final DateTime timestamp;

  CachedResponse({
    required this.body,
    required this.statusCode,
    required this.timestamp,
  });
}
