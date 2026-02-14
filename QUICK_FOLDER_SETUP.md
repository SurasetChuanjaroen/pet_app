# ⚡ Quick Folder Setup Guide

## วิธีที่ 1: Auto Setup (แนะนำ!)

### Windows:
```powershell
# เปิด PowerShell ในโฟลเดอร์ pet_friendly_app
.\check_folders.ps1
```

### macOS/Linux:
```bash
# เปิด Terminal ในโฟลเดอร์ pet_friendly_app
bash check_folders.sh
```

---

## วิธีที่ 2: สร้างทีเดียว

### Windows PowerShell:
```powershell
New-Item -ItemType Directory -Force -Path "lib\config","lib\models","lib\providers","lib\services","lib\screens","lib\widgets","lib\utils","assets\images","assets\icons","test\unit","test\integration"
```

### macOS/Linux:
```bash
mkdir -p lib/{config,models,providers,services,screens,widgets,utils} assets/{images,icons} test/{unit,integration}
```

---

## วิธีที่ 3: ทีละโฟลเดอร์ใน VSCode

1. คลิกขวาที่ `lib/` → New Folder
2. สร้างโฟลเดอร์:
   - config
   - models
   - providers
   - services
   - screens
   - widgets
   - utils

3. ทำซ้ำกับ `assets/`:
   - images
   - icons

---

## ตรวจสอบว่าสร้างครบแล้ว

### Windows:
```powershell
tree lib /F
tree assets /F
```

### macOS/Linux:
```bash
tree lib
tree assets
```

หรือใน VSCode: ดูใน Explorer sidebar

---

## โครงสร้างที่ถูกต้อง

```
pet_friendly_app/
├── lib/
│   ├── config/
│   ├── models/
│   ├── providers/
│   ├── services/
│   ├── screens/
│   ├── widgets/
│   ├── utils/
│   └── main.dart
├── assets/
│   ├── images/
│   └── icons/
└── test/
    ├── unit/
    └── integration/
```

---

## เสร็จแล้ว! ต่อไป?

1. ✅ ตรวจสอบว่าโฟลเดอร์ครบ
2. 📦 รัน `flutter pub get`
3. 🔑 ใส่ Google Maps API Key
4. ▶️ รัน `flutter run`

---

## ปัญหาที่พบบ่อย

### "Permission denied"
```bash
# macOS/Linux: ให้สิทธิ์ execute
chmod +x check_folders.sh
```

### "Execution policy"
```powershell
# Windows: Allow scripts
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

**หมายเหตุ:** โปรเจคที่ดาวน์โหลดมาควรมีโฟลเดอร์ครบอยู่แล้ว!
