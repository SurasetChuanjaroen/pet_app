# Assets Folder Structure

## Required Assets

Create the following folder structure in your project:

```
assets/
├── images/
│   ├── logo.png
│   ├── placeholder_dog.png
│   ├── placeholder_cat.png
│   ├── empty_favorites.png
│   └── empty_places.png
│
├── icons/
│   ├── dog.png
│   ├── cat.png
│   ├── rabbit.png
│   ├── bird.png
│   ├── cafe.png
│   ├── restaurant.png
│   ├── hotel.png
│   └── spa.png
│
└── animations/
    └── loading.json (optional - Lottie animation)
```

## Image Specifications

### Logo
- Size: 512x512 px
- Format: PNG with transparency
- Use: App icon and splash screen

### Placeholders
- Size: 400x300 px
- Format: PNG or JPEG
- Use: When images fail to load

### Category Icons
- Size: 128x128 px
- Format: PNG with transparency
- Use: Category filters and markers

## How to Add Assets

1. Create the `assets` folder in project root
2. Add subfolders as shown above
3. Place your image files
4. Update `pubspec.yaml`:

```yaml
flutter:
  uses-material-design: true
  
  assets:
    - assets/images/
    - assets/icons/
    - assets/animations/
```

5. Run `flutter pub get`

## Using Assets in Code

```dart
// Image from assets
Image.asset('assets/images/logo.png')

// Icon from assets
Image.asset('assets/icons/dog.png', width: 24, height: 24)

// Network image with fallback
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => Image.asset('assets/images/placeholder_dog.png'),
  errorWidget: (context, url, error) => Image.asset('assets/images/placeholder_dog.png'),
)
```

## Free Image Resources

You can get free pet-friendly images from:
- [Unsplash](https://unsplash.com/s/photos/pet-friendly)
- [Pexels](https://www.pexels.com/search/pet/)
- [Pixabay](https://pixabay.com/images/search/pet/)
- [Flaticon](https://www.flaticon.com/) - for icons

## Optional: Lottie Animations

For loading animations, download from:
- [LottieFiles](https://lottiefiles.com/)

Add to `pubspec.yaml`:
```yaml
dependencies:
  lottie: ^2.7.0
```

Use in code:
```dart
import 'package:lottie/lottie.dart';

Lottie.asset('assets/animations/loading.json', width: 200, height: 200)
```
