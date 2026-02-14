import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Pet Friendly';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'แหล่งรวมสถานที่ Pet Friendly ในประเทศไทย';

  // Colors
  static const Color primaryColor = Color(0xFF6C63FF);
  static const Color secondaryColor = Color(0xFFFF6584);
  static const Color accentColor = Color(0xFFFFA726);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color textColor = Color(0xFF2D3142);
  static const Color textSecondaryColor = Color(0xFF9E9E9E);
  static const Color errorColor = Color(0xFFE57373);
  static const Color successColor = Color(0xFF66BB6A);
  static const Color warningColor = Color(0xFFFFB74D);

  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Font Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeXXLarge = 24.0;

  // Icon Sizes
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;

  // Categories
  static const List<String> categories = [
    'คาเฟ่',
    'ร้านอาหาร',
    'โรงแรม',
    'สปา',
    'สวนสัตว์',
    'ร้านสัตว์',
    'โรงพยาบาลสัตว์',
    'สวนสาธารณะ',
    'อื่นๆ',
  ];

  // Pet Types
  static const List<String> petTypes = [
    'สุนัข',
    'แมว',
    'กระต่าย',
    'นก',
    'ปลา',
    'เต่า',
    'แฮมสเตอร์',
    'อื่นๆ',
  ];

  // Services
  static const List<String> commonServices = [
    'Wi-Fi ฟรี',
    'ที่จอดรถ',
    'ห้องน้ำ',
    'ลิฟต์',
    'รับบัตรเครดิต',
    'สนามเล่นสำหรับสัตว์',
    'อาหารสำหรับสัตว์',
    'น้ำสำหรับสัตว์',
    'บริการอาบน้ำ',
    'บริการตัดขน',
  ];

  // Rating Labels
  static const Map<double, String> ratingLabels = {
    1.0: 'แย่มาก',
    2.0: 'ไม่ดี',
    3.0: 'ปานกลาง',
    4.0: 'ดี',
    5.0: 'ยอดเยี่ยม',
  };

  // Distance Ranges (in km)
  static const List<double> distanceRanges = [
    1.0,
    3.0,
    5.0,
    10.0,
    20.0,
    50.0,
  ];

  // API Related
  static const int apiTimeout = 30; // seconds
  static const int maxRetries = 3;
  static const int cacheExpiry = 300; // seconds (5 minutes)

  // Pagination
  static const int itemsPerPage = 20;
  static const int placesPerMapLoad = 50;

  // Image
  static const int maxImageSize = 5 * 1024 * 1024; // 5 MB
  static const List<String> allowedImageExtensions = ['jpg', 'jpeg', 'png', 'webp'];
  static const int imageQuality = 85;
  static const int thumbnailSize = 300;

  // Map
  static const double defaultMapZoom = 14.0;
  static const double defaultSearchRadius = 5000; // meters (5 km)
  static const double minMapZoom = 5.0;
  static const double maxMapZoom = 20.0;

  // Location
  static const double bangkokLat = 13.7563;
  static const double bangkokLng = 100.5018;

  // Review
  static const int minReviewLength = 10;
  static const int maxReviewLength = 500;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPhoneLength = 10;

  // URLs
  static const String privacyPolicyUrl = 'https://yourwebsite.com/privacy';
  static const String termsOfServiceUrl = 'https://yourwebsite.com/terms';
  static const String supportEmail = 'support@petfriendly.com';
  static const String facebookUrl = 'https://facebook.com/petfriendlyapp';
  static const String instagramUrl = 'https://instagram.com/petfriendlyapp';

  // Error Messages
  static const String errorGeneric = 'เกิดข้อผิดพลาด กรุณาลองใหม่อีกครั้ง';
  static const String errorNetwork = 'ไม่สามารถเชื่อมต่ออินเทอร์เน็ตได้';
  static const String errorTimeout = 'หมดเวลาในการเชื่อมต่อ';
  static const String errorLocation = 'ไม่สามารถเข้าถึงตำแหน่งของคุณได้';
  static const String errorNoData = 'ไม่พบข้อมูล';

  // Success Messages
  static const String successReview = 'เพิ่มรีวิวเรียบร้อยแล้ว';
  static const String successFavorite = 'เพิ่มในรายการโปรดแล้ว';
  static const String successRemoveFavorite = 'ลบออกจากรายการโปรดแล้ว';

  // Shared Preferences Keys
  static const String keyFavorites = 'favorites';
  static const String keyRecentSearches = 'recent_searches';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguage = 'language';
  static const String keyFirstLaunch = 'first_launch';
  static const String keyLastLocation = 'last_location';

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // Debounce
  static const Duration searchDebounce = Duration(milliseconds: 500);

  // Social Media Prefixes
  static const String facebookPrefix = 'https://facebook.com/';
  static const String instagramPrefix = 'https://instagram.com/';
  static const String linePrefix = 'https://line.me/ti/p/';

  // Date Formats
  static const String dateFormatShort = 'dd/MM/yyyy';
  static const String dateFormatLong = 'dd MMMM yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';

  // Regular Expressions
  static final RegExp emailRegex = RegExp(
    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
  );
  static final RegExp phoneRegex = RegExp(r'^0[0-9]{8,9}$');
  static final RegExp urlRegex = RegExp(
    r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
  );
}

class AssetPaths {
  // Images
  static const String logo = 'assets/images/logo.png';
  static const String placeholder = 'assets/images/placeholder.png';
  static const String emptyState = 'assets/images/empty_state.png';
  static const String errorState = 'assets/images/error_state.png';

  // Icons
  static const String iconDog = 'assets/icons/dog.png';
  static const String iconCat = 'assets/icons/cat.png';
  static const String iconPet = 'assets/icons/pet.png';

  // Lottie Animations (if using)
  static const String loadingAnimation = 'assets/animations/loading.json';
  static const String successAnimation = 'assets/animations/success.json';
  static const String errorAnimation = 'assets/animations/error.json';
}

class RouteNames {
  static const String home = '/';
  static const String explore = '/explore';
  static const String map = '/map';
  static const String placeDetail = '/place-detail';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String login = '/login';
  static const String register = '/register';
  static const String search = '/search';
  static const String reviews = '/reviews';
  static const String addReview = '/add-review';
}
