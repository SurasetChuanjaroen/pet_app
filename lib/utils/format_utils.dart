import 'package:intl/intl.dart';

class FormatUtils {
  /// Format วันที่เป็นภาษาไทย
  static String formatDate(DateTime date, {String format = 'dd MMM yyyy'}) {
    return DateFormat(format, 'th').format(date);
  }

  /// Format วันที่แบบสั้น (เช่น "2 ชม. ที่แล้ว", "3 วันที่แล้ว")
  static String formatTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'เมื่อสักครู่';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} นาทีที่แล้ว';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} ชั่วโมงที่แล้ว';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} วันที่แล้ว';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks สัปดาห์ที่แล้ว';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months เดือนที่แล้ว';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ปีที่แล้ว';
    }
  }

  /// Format ราคา (เช่น 1234.5 -> "฿1,234.50")
  static String formatPrice(double price) {
    final formatter = NumberFormat('#,##0.00', 'th');
    return '฿${formatter.format(price)}';
  }

  /// Format ระยะทาง (เช่น 1.5 -> "1.5 กม.", 0.5 -> "500 ม.")
  static String formatDistance(double distanceInKm) {
    if (distanceInKm < 1) {
      return '${(distanceInKm * 1000).toStringAsFixed(0)} ม.';
    } else {
      return '${distanceInKm.toStringAsFixed(1)} กม.';
    }
  }

  /// Format คะแนน (เช่น 4.5 -> "4.5")
  static String formatRating(double rating) {
    return rating.toStringAsFixed(1);
  }

  /// Format เบอร์โทรศัพท์ (เช่น "0812345678" -> "081-234-5678")
  static String formatPhoneNumber(String phone) {
    if (phone.length == 10) {
      return '${phone.substring(0, 3)}-${phone.substring(3, 6)}-${phone.substring(6)}';
    }
    return phone;
  }

  /// ตัดข้อความยาวเกิน
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  /// แปลงวันในสัปดาห์เป็นภาษาไทย
  static String getDayInThai(String day) {
    final days = {
      'Monday': 'จันทร์',
      'Tuesday': 'อังคาร',
      'Wednesday': 'พุธ',
      'Thursday': 'พฤหัสบดี',
      'Friday': 'ศุกร์',
      'Saturday': 'เสาร์',
      'Sunday': 'อาทิทย์',
    };
    return days[day] ?? day;
  }

  /// Format เวลาเปิด-ปิด (เช่น "10:00-20:00" -> "10:00 - 20:00 น.")
  static String formatOpeningHours(String hours) {
    if (hours.contains('24')) {
      return 'เปิด 24 ชั่วโมง';
    }
    if (hours.toLowerCase() == 'closed') {
      return 'ปิด';
    }
    return '$hours น.';
  }

  /// ตรวจสอบว่าเปิดอยู่ตอนนี้หรือไม่
  static bool isOpenNow(Map<String, String>? openingHours) {
    if (openingHours == null) return false;

    final now = DateTime.now();
    final dayName = DateFormat('EEEE').format(now);
    final currentHours = openingHours[dayName];

    if (currentHours == null) return false;
    if (currentHours.contains('24')) return true;
    if (currentHours.toLowerCase() == 'closed') return false;

    try {
      final parts = currentHours.split('-');
      if (parts.length != 2) return false;

      final openTime = _parseTime(parts[0].trim());
      final closeTime = _parseTime(parts[1].trim());
      final currentTime = TimeOfDay.now();

      return _isTimeBetween(currentTime, openTime, closeTime);
    } catch (e) {
      return false;
    }
  }

  static TimeOfDay _parseTime(String time) {
    final parts = time.split(':');
    return TimeOfDay(
      hour: int.parse(parts[0]),
      minute: int.parse(parts[1]),
    );
  }

  static bool _isTimeBetween(
    TimeOfDay current,
    TimeOfDay open,
    TimeOfDay close,
  ) {
    final currentMinutes = current.hour * 60 + current.minute;
    final openMinutes = open.hour * 60 + open.minute;
    final closeMinutes = close.hour * 60 + close.minute;

    if (closeMinutes < openMinutes) {
      // ข้ามวัน
      return currentMinutes >= openMinutes || currentMinutes <= closeMinutes;
    } else {
      return currentMinutes >= openMinutes && currentMinutes <= closeMinutes;
    }
  }

  /// Validate email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Validate เบอร์โทร (ไทย)
  static bool isValidThaiPhone(String phone) {
    // เช็คว่าเป็นเบอร์มือถือไทย (08x, 09x) หรือ เบอร์บ้าน (0x)
    return RegExp(r'^0[0-9]{8,9}$').hasMatch(phone);
  }

  /// สร้าง URL สำหรับ Google Maps navigation
  static String getGoogleMapsUrl(double lat, double lng) {
    return 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
  }

  /// สร้าง URL สำหรับโทร
  static String getPhoneUrl(String phone) {
    return 'tel:${phone.replaceAll(RegExp(r'[^0-9+]'), '')}';
  }

  /// แปลง category เป็น emoji
  static String getCategoryEmoji(String category) {
    final emojis = {
      'คาเฟ่': '☕',
      'ร้านอาหาร': '🍽️',
      'โรงแรม': '🏨',
      'สปา': '💆',
      'สวนสัตว์': '🦁',
      'ร้านสัตว์': '🐾',
      'โรงพยาบาลสัตว์': '🏥',
      'สวนสาธารณะ': '🌳',
    };
    return emojis[category] ?? '📍';
  }

  /// แปลง pet type เป็น emoji
  static String getPetEmoji(String petType) {
    final emojis = {
      'สุนัข': '🐕',
      'แมว': '🐈',
      'กระต่าย': '🐰',
      'นก': '🐦',
      'ปลา': '🐟',
      'เต่า': '🐢',
      'แฮมสเตอร์': '🐹',
    };
    return emojis[petType] ?? '🐾';
  }

  /// Capitalize คำแรก
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// แปลง List เป็น String (เช่น ["A", "B", "C"] -> "A, B และ C")
  static String listToString(List<String> items) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items[0];
    if (items.length == 2) return '${items[0]} และ ${items[1]}';
    
    final allButLast = items.sublist(0, items.length - 1).join(', ');
    return '$allButLast และ ${items.last}';
  }

  /// คำนวณเปอร์เซ็นต์
  static String formatPercentage(double value, {int decimals = 0}) {
    return '${(value * 100).toStringAsFixed(decimals)}%';
  }

  /// Format จำนวนคน (เช่น 1234 -> "1.2K", 1234567 -> "1.2M")
  static String formatCount(int count) {
    if (count < 1000) return count.toString();
    if (count < 1000000) return '${(count / 1000).toStringAsFixed(1)}K';
    return '${(count / 1000000).toStringAsFixed(1)}M';
  }
}
