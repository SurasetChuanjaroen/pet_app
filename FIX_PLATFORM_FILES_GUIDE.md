# 🔧 แก้ไขไฟล์ Android และ iOS ที่ไม่ครบ

## ⚡ วิธีแก้เร็วที่สุด (แนะนำ!)

### Windows - PowerShell:

```powershell
# 1. ไปที่โฟลเดอร์โปรเจค
cd D:\PROJECT\GITHUB\PET_FRIENDLY_APP

# 2. รันสคริปต์ (จะทำทุกอย่างให้อัตโนมัติ)
.\fix_platform_files.ps1
```

### macOS/Linux - Terminal:

```bash
# 1. ไปที่โฟลเดอร์โปรเจค
cd ~/Projects/pet_friendly_app

# 2. ให้สิทธิ์ execute
chmod +x fix_platform_files.sh

# 3. รันสคริปต์
./fix_platform_files.sh
```

**สคริปต์จะทำอะไรบ้าง:**
- ✅ สร้างไฟล์ Android ที่หายไปทั้งหมด
- ✅ สร้างไฟล์ iOS ที่หายไปทั้งหมด
- ✅ เพิ่ม permissions ที่จำเป็น
- ✅ เพิ่ม placeholder สำหรับ Google Maps API Key
- ✅ รัน `flutter pub get` ให้อัตโนมัติ

---

## 🛠️ วิธีแก้แบบ Manual

### ขั้นตอนที่ 1: สร้างไฟล์ Platform ใหม่

```bash
cd D:\PROJECT\GITHUB\PET_FRIENDLY_APP

# สร้าง Android files
flutter create --platforms=android .

# สร้าง iOS files
flutter create --platforms=ios .
```

### ขั้นตอนที่ 2: อัปเดต AndroidManifest.xml

**ไฟล์:** `android\app\src\main\AndroidManifest.xml`

เปิดไฟล์แล้วแก้ให้เหมือนนี้:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- เพิ่ม Permissions ตรงนี้ -->
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />

    <application
        android:label="Pet Friendly"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            
            <meta-data
              android:name="io.flutter.embedding.android.NormalTheme"
              android:resource="@style/NormalTheme"
              />
            
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        
        <!-- เพิ่ม Google Maps API Key ตรงนี้ -->
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE"/>
        
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>
</manifest>
```

### ขั้นตอนที่ 3: อัปเดต Info.plist

**ไฟล์:** `ios\Runner\Info.plist`

เปิดไฟล์แล้วเพิ่มก่อน `</dict>`:

```xml
	<!-- Location Permissions -->
	<key>NSLocationWhenInUseUsageDescription</key>
	<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>
	<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
	<string>แอปต้องการใช้ตำแหน่งของคุณเพื่อค้นหาสถานที่ใกล้เคียง</string>
	
	<!-- Google Maps API Key -->
	<key>GMSApiKey</key>
	<string>YOUR_GOOGLE_MAPS_API_KEY_HERE</string>
</dict>
```

### ขั้นตอนที่ 4: ติดตั้ง Dependencies

```bash
flutter pub get
```

---

## 🔑 ขั้นตอนถัดไป: ใส่ Google Maps API Key

### 1. ขอ API Key:

1. ไปที่: https://console.cloud.google.com/
2. สร้าง Project ใหม่
3. ไปที่ **APIs & Services → Library**
4. Enable APIs:
   - ✅ Maps SDK for Android
   - ✅ Maps SDK for iOS
   - ✅ Places API
5. ไปที่ **APIs & Services → Credentials**
6. คลิก **Create Credentials → API Key**
7. Copy API Key

### 2. ใส่ API Key:

**Android:** `android\app\src\main\AndroidManifest.xml`
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="AIzaSyXXXXXXXXXXXXXXXXXXXXXXX"/>  ← ใส่ตรงนี้
```

**iOS:** `ios\Runner\Info.plist`
```xml
<key>GMSApiKey</key>
<string>AIzaSyXXXXXXXXXXXXXXXXXXXXXXX</string>  ← ใส่ตรงนี้
```

---

## ✅ ตรวจสอบว่าแก้สำเร็จ

### 1. ตรวจสอบโครงสร้าง Android:

```bash
dir android\app\src\main

# ควรเห็น:
# AndroidManifest.xml  ← ต้องมี!
```

### 2. ตรวจสอบโครงสร้าง iOS:

```bash
dir ios\Runner

# ควรเห็น:
# Info.plist  ← ต้องมี!
```

### 3. ตรวจสอบ Dependencies:

```bash
flutter pub get

# ควรสำเร็จไม่มี error
```

### 4. ลองรันแอป:

```bash
# เริ่ม emulator
flutter emulators --launch <emulator_name>

# รันแอป
flutter run
```

---

## 🐛 แก้ปัญหาที่อาจเจอ

### "Execution policy error" (Windows)

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### "Permission denied" (macOS/Linux)

```bash
chmod +x fix_platform_files.sh
```

### "Flutter command not found"

```bash
# ตรวจสอบว่าติดตั้ง Flutter แล้ว
flutter --version

# ถ้ายังไม่มี ให้ติดตั้งก่อน
```

### "Android SDK not found"

```bash
# ตั้งค่า Android SDK path
flutter config --android-sdk C:\Users\<username>\AppData\Local\Android\Sdk
```

---

## 📋 Checklist หลังแก้เสร็จ

- [ ] ไฟล์ `android\app\src\main\AndroidManifest.xml` มีอยู่
- [ ] ไฟล์ `ios\Runner\Info.plist` มีอยู่
- [ ] มี Permissions ใน AndroidManifest.xml
- [ ] มี Permissions ใน Info.plist
- [ ] มี Google Maps API Key placeholder
- [ ] รัน `flutter pub get` สำเร็จ
- [ ] ใส่ Google Maps API Key จริง
- [ ] Enable APIs ใน Google Console
- [ ] ทดสอบรันแอป

---

## 🎯 สรุป

**ใช้สคริปต์ (แนะนำ):**
```bash
# Windows
.\fix_platform_files.ps1

# macOS/Linux
./fix_platform_files.sh
```

**หรือทำ Manual:**
1. `flutter create --platforms=android,ios .`
2. แก้ AndroidManifest.xml
3. แก้ Info.plist
4. `flutter pub get`
5. ใส่ API Key
6. `flutter run`

---

## 📞 ยังไม่ได้?

ถ้ายังมีปัญหา บอกได้เลย:
- Error message อะไร?
- รันคำสั่งอะไร?
- ติดตรงไหน?

ฉันจะช่วยแก้ให้! 😊
