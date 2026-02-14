# App Icon Setup Guide

## Option 1: Using flutter_launcher_icons (Recommended)

### 1. Add dependency to `pubspec.yaml`

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/icon.png"
  adaptive_icon_background: "#6C63FF"
  adaptive_icon_foreground: "assets/icon/icon_foreground.png"
```

### 2. Create your icon

Create a 1024x1024 px PNG icon and save as:
- `assets/icon/icon.png` (full icon)
- `assets/icon/icon_foreground.png` (foreground layer for Android)

### 3. Generate icons

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

This will automatically generate icons for all platforms and sizes.

## Option 2: Manual Setup

### Android

Create different sizes in `android/app/src/main/res/`:

```
mipmap-mdpi/ic_launcher.png (48x48)
mipmap-hdpi/ic_launcher.png (72x72)
mipmap-xhdpi/ic_launcher.png (96x96)
mipmap-xxhdpi/ic_launcher.png (144x144)
mipmap-xxxhdpi/ic_launcher.png (192x192)
```

### iOS

Replace images in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`:

```
20pt (40x40, 60x60)
29pt (58x58, 87x87)
40pt (80x80, 120x120)
60pt (120x120, 180x180)
1024pt (1024x1024)
```

## Icon Design Guidelines

### Android
- Use Material Design guidelines
- Adaptive icon: foreground + background
- Round, square, and squircle shapes supported
- Use #6C63FF (primary color) as background

### iOS
- Follow Apple HIG
- No transparency
- No rounded corners (iOS adds them)
- Use vibrant colors

## Quick Icon Generator Tools

### Online Tools
1. **AppIcon.co** - https://www.appicon.co/
2. **MakeAppIcon** - https://makeappicon.com/
3. **Icon Kitchen** - https://icon.kitchen/

### Design Tools
1. **Figma** - Free, web-based
2. **Canva** - Easy templates
3. **Adobe Illustrator** - Professional

## Sample Icon Design Prompt

If using AI image generators or asking a designer:

> "Create a modern, minimalist app icon for a pet-friendly places finder app. 
> Features: 
> - A cute paw print symbol
> - Purple gradient (#6C63FF to #5A52E0)
> - Location pin incorporated
> - Rounded square shape
> - Flat design style
> - Size: 1024x1024 px"

## Adaptive Icon (Android)

### Foreground Layer
- Size: 1024x1024 px
- Safe zone: 432x432 px (center)
- Transparent background
- Your main icon/logo

### Background Layer
- Size: 1024x1024 px  
- Solid color or simple pattern
- No transparency
- Use brand color (#6C63FF)

## Testing Icons

### Android
```bash
flutter run
# Check icon on home screen
# Check in app drawer
# Check in Recent apps
```

### iOS
```bash
flutter run
# Check on home screen
# Check in Spotlight search
# Check in Settings
```

## Common Issues

### Icon not updating
```bash
# Android
flutter clean
flutter pub get
flutter run

# iOS
cd ios
rm -rf Pods
pod install
cd ..
flutter run
```

### Icon looks blurry
- Use higher resolution source (1024x1024 minimum)
- Don't upscale small images
- Use vector graphics (SVG) if possible

### Adaptive icon cutoff
- Keep important elements in safe zone (center 66%)
- Test on different devices/launchers
- Avoid placing text near edges

## Color Scheme

Match your app's primary color:
```
Primary: #6C63FF (Purple)
Secondary: #2D3142 (Dark Blue)
Accent: #FF6B6B (Coral)
```

## Example Icon Structure

```
Icon Layers:
1. Background: Solid purple (#6C63FF)
2. Shadow: Subtle gradient
3. Paw Print: White (#FFFFFF)
4. Location Pin: Accent coral (#FF6B6B)
5. Highlight: Light purple shimmer
```
