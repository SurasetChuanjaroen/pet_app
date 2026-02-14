class Validators {
  /// Validate ความว่างของ field
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอก${fieldName ?? 'ข้อมูล'}';
    }
    return null;
  }

  /// Validate email
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกอีเมล';
    }
    
    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'รูปแบบอีเมลไม่ถูกต้อง';
    }
    
    return null;
  }

  /// Validate เบอร์โทรศัพท์ไทย
  static String? thaiPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกเบอร์โทรศัพท์';
    }
    
    final phoneRegex = RegExp(r'^0[0-9]{8,9}$');
    
    if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'[-\s]'), ''))) {
      return 'รูปแบบเบอร์โทรศัพท์ไม่ถูกต้อง';
    }
    
    return null;
  }

  /// Validate รหัสผ่าน
  static String? password(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกรหัสผ่าน';
    }
    
    if (value.length < minLength) {
      return 'รหัสผ่านต้องมีอย่างน้อย $minLength ตัวอักษร';
    }
    
    return null;
  }

  /// Validate รหัสผ่านที่ต้องมีความซับซ้อน
  static String? strongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกรหัสผ่าน';
    }
    
    if (value.length < 8) {
      return 'รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร';
    }
    
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'รหัสผ่านต้องมีตัวพิมพ์ใหญ่อย่างน้อย 1 ตัว';
    }
    
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'รหัสผ่านต้องมีตัวพิมพ์เล็กอย่างน้อย 1 ตัว';
    }
    
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'รหัสผ่านต้องมีตัวเลขอย่างน้อย 1 ตัว';
    }
    
    return null;
  }

  /// Validate ยืนยันรหัสผ่าน
  static String? confirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return 'กรุณายืนยันรหัสผ่าน';
    }
    
    if (value != password) {
      return 'รหัสผ่านไม่ตรงกัน';
    }
    
    return null;
  }

  /// Validate ความยาวขั้นต่ำ
  static String? minLength(String? value, int min, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอก${fieldName ?? 'ข้อมูล'}';
    }
    
    if (value.length < min) {
      return '${fieldName ?? 'ข้อมูล'}ต้องมีอย่างน้อย $min ตัวอักษร';
    }
    
    return null;
  }

  /// Validate ความยาวสูงสุด
  static String? maxLength(String? value, int max, {String? fieldName}) {
    if (value != null && value.length > max) {
      return '${fieldName ?? 'ข้อมูล'}ต้องไม่เกิน $max ตัวอักษร';
    }
    
    return null;
  }

  /// Validate ตัวเลขเท่านั้น
  static String? numeric(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอก${fieldName ?? 'ตัวเลข'}';
    }
    
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return '${fieldName ?? 'ข้อมูล'}ต้องเป็นตัวเลขเท่านั้น';
    }
    
    return null;
  }

  /// Validate URL
  static String? url(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอก URL';
    }
    
    final urlRegex = RegExp(
      r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
    );
    
    if (!urlRegex.hasMatch(value)) {
      return 'รูปแบบ URL ไม่ถูกต้อง';
    }
    
    return null;
  }

  /// Validate ช่วงตัวเลข
  static String? numberRange(
    String? value,
    double min,
    double max, {
    String? fieldName,
  }) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอก${fieldName ?? 'ตัวเลข'}';
    }
    
    final number = double.tryParse(value);
    if (number == null) {
      return '${fieldName ?? 'ข้อมูล'}ต้องเป็นตัวเลข';
    }
    
    if (number < min || number > max) {
      return '${fieldName ?? 'ตัวเลข'}ต้องอยู่ระหว่าง $min ถึง $max';
    }
    
    return null;
  }

  /// Validate rating (1-5)
  static String? rating(double? value) {
    if (value == null) {
      return 'กรุณาให้คะแนน';
    }
    
    if (value < 1 || value > 5) {
      return 'คะแนนต้องอยู่ระหว่าง 1 ถึง 5';
    }
    
    return null;
  }

  /// Validate comment/review
  static String? comment(String? value, {int minLength = 10}) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณาเขียนความคิดเห็น';
    }
    
    if (value.trim().length < minLength) {
      return 'ความคิดเห็นต้องมีอย่างน้อย $minLength ตัวอักษร';
    }
    
    return null;
  }

  /// Combine multiple validators
  static String? Function(String?) combine(
    List<String? Function(String?)> validators,
  ) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }

  /// Validate ว่าเป็นตัวเลขบวก
  static String? positiveNumber(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอก${fieldName ?? 'ตัวเลข'}';
    }
    
    final number = double.tryParse(value);
    if (number == null) {
      return '${fieldName ?? 'ข้อมูล'}ต้องเป็นตัวเลข';
    }
    
    if (number <= 0) {
      return '${fieldName ?? 'ตัวเลข'}ต้องมากกว่า 0';
    }
    
    return null;
  }

  /// Validate บัตรประชาชน (13 หลัก)
  static String? thaiNationalId(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกเลขบัตรประชาชน';
    }
    
    final cleaned = value.replaceAll(RegExp(r'[-\s]'), '');
    
    if (!RegExp(r'^[0-9]{13}$').hasMatch(cleaned)) {
      return 'เลขบัตรประชาชนต้องเป็นตัวเลข 13 หลัก';
    }
    
    // Validate checksum (ถ้าต้องการความเข้มงวดมาก)
    // ... implementation of mod-11 algorithm
    
    return null;
  }

  /// Validate วันเกิด (ต้องอายุมากกว่า minAge ปี)
  static String? birthDate(String? value, {int minAge = 13}) {
    if (value == null || value.isEmpty) {
      return 'กรุณาเลือกวันเกิด';
    }
    
    try {
      final date = DateTime.parse(value);
      final now = DateTime.now();
      final age = now.year - date.year;
      
      if (date.isAfter(now)) {
        return 'วันเกิดต้องไม่เกินวันปัจจุบัน';
      }
      
      if (age < minAge) {
        return 'อายุต้องมากกว่า $minAge ปี';
      }
      
      return null;
    } catch (e) {
      return 'รูปแบบวันที่ไม่ถูกต้อง';
    }
  }

  /// Validate file size (bytes)
  static String? fileSize(int? bytes, int maxBytes) {
    if (bytes == null || bytes == 0) {
      return 'กรุณาเลือกไฟล์';
    }
    
    if (bytes > maxBytes) {
      final maxMB = (maxBytes / (1024 * 1024)).toStringAsFixed(1);
      return 'ขนาดไฟล์ต้องไม่เกิน $maxMB MB';
    }
    
    return null;
  }

  /// Validate file extension
  static String? fileExtension(String? filename, List<String> allowedExtensions) {
    if (filename == null || filename.isEmpty) {
      return 'กรุณาเลือกไฟล์';
    }
    
    final extension = filename.split('.').last.toLowerCase();
    
    if (!allowedExtensions.contains(extension)) {
      return 'รองรับเฉพาะไฟล์ ${allowedExtensions.join(', ')}';
    }
    
    return null;
  }
}
