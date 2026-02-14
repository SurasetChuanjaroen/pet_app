import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  /// ตรวจสอบและขอ permission location
  static Future<bool> checkAndRequestPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    // ตรวจสอบว่าเปิด location service หรือไม่
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    // ตรวจสอบ permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  /// ดึงตำแหน่งปัจจุบัน
  static Future<Position?> getCurrentLocation() async {
    try {
      final hasPermission = await checkAndRequestPermission();
      if (!hasPermission) {
        return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }

  /// คำนวณระยะทางระหว่าง 2 จุด (เป็นกิโลเมตร)
  static double calculateDistance(
    double startLat,
    double startLng,
    double endLat,
    double endLng,
  ) {
    return Geolocator.distanceBetween(
          startLat,
          startLng,
          endLat,
          endLng,
        ) /
        1000; // แปลงเป็น km
  }

  /// แปลง coordinates เป็นที่อยู่
  static Future<String?> getAddressFromCoordinates(
    double lat,
    double lng,
  ) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}';
      }
      return null;
    } catch (e) {
      print('Error getting address: $e');
      return null;
    }
  }

  /// แปลงที่อยู่เป็น coordinates
  static Future<Position?> getCoordinatesFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        final location = locations.first;
        return Position(
          latitude: location.latitude,
          longitude: location.longitude,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        );
      }
      return null;
    } catch (e) {
      print('Error getting coordinates: $e');
      return null;
    }
  }

  /// Stream ตำแหน่งแบบ real-time
  static Stream<Position> getPositionStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // อัพเดทเมื่อเคลื่อนที่ 10 เมตร
      ),
    );
  }

  /// เปิดการตั้งค่า location ของเครื่อง
  static Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

  /// ตรวจสอบว่าอยู่ในรัศมีที่กำหนดหรือไม่
  static bool isWithinRadius(
    double centerLat,
    double centerLng,
    double pointLat,
    double pointLng,
    double radiusInKm,
  ) {
    final distance = calculateDistance(
      centerLat,
      centerLng,
      pointLat,
      pointLng,
    );
    return distance <= radiusInKm;
  }

  /// หาสถานที่ที่ใกล้ที่สุด
  static Map<String, dynamic>? findNearestPlace(
    double userLat,
    double userLng,
    List<Map<String, dynamic>> places,
  ) {
    if (places.isEmpty) return null;

    Map<String, dynamic>? nearest;
    double minDistance = double.infinity;

    for (var place in places) {
      final distance = calculateDistance(
        userLat,
        userLng,
        place['lat'],
        place['lng'],
      );

      if (distance < minDistance) {
        minDistance = distance;
        nearest = place;
        nearest['distance'] = distance;
      }
    }

    return nearest;
  }

  /// เรียงสถานที่ตามระยะทาง (ใกล้ไปไกล)
  static List<Map<String, dynamic>> sortPlacesByDistance(
    double userLat,
    double userLng,
    List<Map<String, dynamic>> places,
  ) {
    final placesWithDistance = places.map((place) {
      final distance = calculateDistance(
        userLat,
        userLng,
        place['lat'],
        place['lng'],
      );
      return {...place, 'distance': distance};
    }).toList();

    placesWithDistance.sort((a, b) => 
      (a['distance'] as double).compareTo(b['distance'] as double)
    );

    return placesWithDistance;
  }
}
