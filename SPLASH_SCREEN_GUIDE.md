# Splash Screen Setup Guide

## Using flutter_native_splash (Recommended)

### 1. Add to `pubspec.yaml`

```yaml
dev_dependencies:
  flutter_native_splash: ^2.3.9

flutter_native_splash:
  # Splash screen color (use your brand color)
  color: "#6C63FF"
  
  # Splash image
  image: assets/splash/splash_logo.png
  
  # Brand image (optional - shows below main image)
  # branding: assets/splash/branding.png
  
  # Android specific
  android: true
  android_12:
    image: assets/splash/splash_logo_android12.png
    color: "#6C63FF"
    icon_background_color: "#6C63FF"
  
  # iOS specific  
  ios: true
  
  # Web specific
  web: false
  
  # Dark mode (optional)
  color_dark: "#2D3142"
  image_dark: assets/splash/splash_logo_dark.png
  
  # Full screen
  fullscreen: true
  
  # Keep splash until app is ready
  android_gravity: center
  ios_content_mode: center
```

### 2. Create splash assets

Create images in `assets/splash/`:

**splash_logo.png**
- Size: 1200x1200 px (transparent background)
- Center your logo/icon
- Keep safe area: 900x900 px

**splash_logo_android12.png** (for Android 12+)
- Size: 1152x1152 px
- Adaptive icon safe zone: 768x768 px

### 3. Generate splash screens

```bash
flutter pub get
flutter pub run flutter_native_splash:create
```

### 4. Remove splash when app is ready

In your `main.dart`:

```dart
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Remove splash when app is ready
    FlutterNativeSplash.remove();
    
    return MaterialApp(...);
  }
}
```

### 5. Delayed removal (optional)

```dart
// Remove after initialization
Future<void> initialization() async {
  await Future.delayed(const Duration(seconds: 1));
  // Load data, check auth, etc.
}

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  await initialization();
  FlutterNativeSplash.remove();
  
  runApp(const MyApp());
}
```

## Manual Setup (Alternative)

### Android

1. Create drawable in `android/app/src/main/res/drawable/splash.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item android:drawable="@color/splash_color"/>
    <item>
        <bitmap
            android:gravity="center"
            android:src="@drawable/splash_logo"/>
    </item>
</layer-list>
```

2. Add color in `android/app/src/main/res/values/colors.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="splash_color">#6C63FF</color>
</resources>
```

3. Update `android/app/src/main/res/values/styles.xml`:

```xml
<style name="LaunchTheme" parent="@android:style/Theme.Light.NoTitleBar">
    <item name="android:windowBackground">@drawable/splash</item>
</style>
```

### iOS

1. Open `ios/Runner.xcworkspace` in Xcode
2. Navigate to `Runner/Assets.xcassets/LaunchImage.imageset`
3. Replace with your splash images:
   - LaunchImage.png (1x - 320x568)
   - LaunchImage@2x.png (2x - 640x1136)
   - LaunchImage@3x.png (3x - 1242x2208)

4. Update `ios/Runner/Base.lproj/LaunchScreen.storyboard`

## Design Guidelines

### Image Requirements

**Logo/Icon**
- Format: PNG with transparency
- Size: 1200x1200 px minimum
- Safe area: Keep important elements in center 75%
- Simple design: Splash shows briefly

**Background**
- Use solid color (brand color)
- Avoid gradients on Android 12+
- Match your app theme

### Colors

**Light Theme**
```
Background: #6C63FF (Primary Purple)
Logo: White or transparent
```

**Dark Theme** (optional)
```
Background: #2D3142 (Dark Blue)
Logo: White or light colored
```

### Android 12+ Specific

Android 12 uses adaptive splash:
- Icon-only (no background image)
- Centered circular icon
- Maximum size: 240dp (768px @ xxxhdpi)
- Keep it simple: icon + background color

## Splash Screen Checklist

- [ ] Created splash logo (1200x1200 px)
- [ ] Added flutter_native_splash to pubspec.yaml
- [ ] Configured colors (light/dark)
- [ ] Generated splash screens
- [ ] Tested on Android
- [ ] Tested on iOS
- [ ] Tested on different screen sizes
- [ ] Added removal code in main.dart
- [ ] Optimized image size (< 200KB)
- [ ] Checked Android 12+ compatibility

## Common Issues

### Splash not showing
```bash
flutter clean
flutter pub get
flutter pub run flutter_native_splash:create
flutter run
```

### White screen flash
- Ensure `fullscreen: true`
- Match splash background to first screen background
- Remove splash only when first frame is rendered

### Image looks stretched
- Use correct aspect ratio
- Set gravity/content mode to `center`
- Don't use fill or scale modes

### Different on Android 12
- Android 12 forces adaptive splash
- Provide separate android_12 configuration
- Test on Android 12+ device

## Testing

### Android
```bash
flutter run --release
# Test on multiple Android versions
# Test on different screen sizes
```

### iOS  
```bash
flutter run --release
# Test on different iPhone models
# Test on iPad
```

### Hot Reload Note
⚠️ Splash changes require full app restart:
```bash
flutter run
# Press R (not r) for full restart
```

## Performance Tips

1. **Optimize images**
   - Use TinyPNG or ImageOptim
   - Keep under 200KB
   - Use PNG-8 if possible

2. **Keep it simple**
   - Single logo/icon
   - Solid background
   - No animations (native splash)

3. **Quick removal**
   - Remove splash ASAP
   - Show loading indicator on main screen if needed
   - Don't delay unnecessarily

## Example: Full Setup

```yaml
# pubspec.yaml
dev_dependencies:
  flutter_native_splash: ^2.3.9

flutter_native_splash:
  color: "#6C63FF"
  image: assets/splash/splash_logo.png
  android: true
  android_12:
    image: assets/splash/splash_logo.png
    color: "#6C63FF"
  ios: true
  fullscreen: true
```

```dart
// main.dart
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Your initialization code
    await Future.delayed(const Duration(milliseconds: 500));
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(...);
  }
}
```

## Resources

- [flutter_native_splash package](https://pub.dev/packages/flutter_native_splash)
- [Android Splash Screen guide](https://developer.android.com/develop/ui/views/launch/splash-screen)
- [iOS Launch Screen guide](https://developer.apple.com/design/human-interface-guidelines/launch-screens)
