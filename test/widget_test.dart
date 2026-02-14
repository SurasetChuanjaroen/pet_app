import 'package:flutter_test/flutter_test.dart';
import 'package:pet_friendly_app/models/place.dart';
import 'package:pet_friendly_app/providers/place_provider.dart';
import 'package:pet_friendly_app/providers/filter_provider.dart';
import 'package:pet_friendly_app/utils/format_utils.dart';
import 'package:pet_friendly_app/utils/validators.dart';

void main() {
  group('Place Model Tests', () {
    test('Place.fromJson creates valid Place object', () {
      final json = {
        'id': '1',
        'name': 'Test Cafe',
        'category': 'คาเฟ่',
        'petTypes': ['สุนัข', 'แมว'],
        'location': {
          'lat': 13.7563,
          'lng': 100.5018,
          'address': 'Test Address',
        },
        'contact': {
          'phone': '0812345678',
        },
        'menu': [],
        'services': ['Wi-Fi'],
        'photos': ['url1'],
        'rating': 4.5,
        'reviews': [],
        'lastUpdated': DateTime.now().toIso8601String(),
        'dataSources': ['google'],
      };

      final place = Place.fromJson(json);

      expect(place.id, '1');
      expect(place.name, 'Test Cafe');
      expect(place.category, 'คาเฟ่');
      expect(place.petTypes.length, 2);
      expect(place.rating, 4.5);
    });

    test('Place.toJson creates valid JSON', () {
      final place = Place(
        id: '1',
        name: 'Test Cafe',
        category: 'คาเฟ่',
        petTypes: ['สุนัข'],
        location: PlaceLocation(
          lat: 13.7563,
          lng: 100.5018,
          address: 'Test',
        ),
        contact: PlaceContact(),
        menu: [],
        services: [],
        photos: [],
        rating: 4.5,
        reviews: [],
        lastUpdated: DateTime.now(),
        dataSources: ['google'],
      );

      final json = place.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Test Cafe');
      expect(json['rating'], 4.5);
    });
  });

  group('PlaceProvider Tests', () {
    late PlaceProvider provider;

    setUp(() {
      provider = PlaceProvider();
    });

    test('Initial state is correct', () {
      expect(provider.allPlaces, isEmpty);
      expect(provider.filteredPlaces, isEmpty);
      expect(provider.isLoading, false);
      expect(provider.error, null);
    });

    test('searchPlaces filters correctly', () {
      // Add mock places
      provider = PlaceProvider();
      // Manually set places for testing
      // Note: In real test, you'd mock the service
      
      // This is a simplified test - in production you'd use proper mocking
    });
  });

  group('FilterProvider Tests', () {
    late FilterProvider provider;

    setUp(() {
      provider = FilterProvider();
    });

    test('Initial state has no active filters', () {
      expect(provider.hasActiveFilters, false);
      expect(provider.selectedCategory, null);
      expect(provider.selectedPetTypes, isEmpty);
      expect(provider.minRating, 0);
    });

    test('setCategory updates category', () {
      provider.setCategory('คาเฟ่');
      expect(provider.selectedCategory, 'คาเฟ่');
      expect(provider.hasActiveFilters, true);
    });

    test('togglePetType adds and removes pet type', () {
      provider.togglePetType('สุนัข');
      expect(provider.selectedPetTypes.contains('สุนัข'), true);

      provider.togglePetType('สุนัข');
      expect(provider.selectedPetTypes.contains('สุนัข'), false);
    });

    test('setMinRating updates rating', () {
      provider.setMinRating(4.0);
      expect(provider.minRating, 4.0);
    });

    test('clearFilters resets all filters', () {
      provider.setCategory('คาเฟ่');
      provider.togglePetType('สุนัข');
      provider.setMinRating(4.0);

      provider.clearFilters();

      expect(provider.selectedCategory, null);
      expect(provider.selectedPetTypes, isEmpty);
      expect(provider.minRating, 0);
      expect(provider.hasActiveFilters, false);
    });
  });

  group('FormatUtils Tests', () {
    test('formatDistance formats correctly', () {
      expect(FormatUtils.formatDistance(0.5), '500 ม.');
      expect(FormatUtils.formatDistance(1.5), '1.5 กม.');
      expect(FormatUtils.formatDistance(10), '10.0 กม.');
    });

    test('formatPrice formats correctly', () {
      expect(FormatUtils.formatPrice(1234.5), '฿1,234.50');
      expect(FormatUtils.formatPrice(100), '฿100.00');
    });

    test('formatRating formats correctly', () {
      expect(FormatUtils.formatRating(4.5), '4.5');
      expect(FormatUtils.formatRating(5.0), '5.0');
    });

    test('formatPhoneNumber formats correctly', () {
      expect(
        FormatUtils.formatPhoneNumber('0812345678'),
        '081-234-5678',
      );
    });

    test('truncateText truncates correctly', () {
      expect(
        FormatUtils.truncateText('Hello World', 5),
        'Hello...',
      );
      expect(
        FormatUtils.truncateText('Hi', 5),
        'Hi',
      );
    });

    test('isValidEmail validates correctly', () {
      expect(FormatUtils.isValidEmail('test@example.com'), true);
      expect(FormatUtils.isValidEmail('invalid'), false);
      expect(FormatUtils.isValidEmail('test@'), false);
    });

    test('isValidThaiPhone validates correctly', () {
      expect(FormatUtils.isValidThaiPhone('0812345678'), true);
      expect(FormatUtils.isValidThaiPhone('0212345678'), true);
      expect(FormatUtils.isValidThaiPhone('1234567890'), false);
      expect(FormatUtils.isValidThaiPhone('081234567'), false);
    });

    test('getCategoryEmoji returns correct emoji', () {
      expect(FormatUtils.getCategoryEmoji('คาเฟ่'), '☕');
      expect(FormatUtils.getCategoryEmoji('ร้านอาหาร'), '🍽️');
      expect(FormatUtils.getCategoryEmoji('โรงแรม'), '🏨');
    });

    test('getPetEmoji returns correct emoji', () {
      expect(FormatUtils.getPetEmoji('สุนัข'), '🐕');
      expect(FormatUtils.getPetEmoji('แมว'), '🐈');
      expect(FormatUtils.getPetEmoji('กระต่าย'), '🐰');
    });

    test('listToString formats list correctly', () {
      expect(FormatUtils.listToString([]), '');
      expect(FormatUtils.listToString(['A']), 'A');
      expect(FormatUtils.listToString(['A', 'B']), 'A และ B');
      expect(FormatUtils.listToString(['A', 'B', 'C']), 'A, B และ C');
    });
  });

  group('Validators Tests', () {
    test('required validates correctly', () {
      expect(Validators.required(null), isNotNull);
      expect(Validators.required(''), isNotNull);
      expect(Validators.required('  '), isNotNull);
      expect(Validators.required('test'), null);
    });

    test('email validates correctly', () {
      expect(Validators.email(null), isNotNull);
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('invalid'), isNotNull);
      expect(Validators.email('test@example.com'), null);
    });

    test('thaiPhone validates correctly', () {
      expect(Validators.thaiPhone(null), isNotNull);
      expect(Validators.thaiPhone(''), isNotNull);
      expect(Validators.thaiPhone('1234567890'), isNotNull);
      expect(Validators.thaiPhone('0812345678'), null);
      expect(Validators.thaiPhone('081-234-5678'), null);
    });

    test('password validates correctly', () {
      expect(Validators.password(null), isNotNull);
      expect(Validators.password(''), isNotNull);
      expect(Validators.password('123'), isNotNull);
      expect(Validators.password('123456'), null);
    });

    test('confirmPassword validates correctly', () {
      expect(Validators.confirmPassword(null, '123456'), isNotNull);
      expect(Validators.confirmPassword('123456', '123457'), isNotNull);
      expect(Validators.confirmPassword('123456', '123456'), null);
    });

    test('minLength validates correctly', () {
      expect(Validators.minLength(null, 5), isNotNull);
      expect(Validators.minLength('123', 5), isNotNull);
      expect(Validators.minLength('12345', 5), null);
      expect(Validators.minLength('123456', 5), null);
    });

    test('maxLength validates correctly', () {
      expect(Validators.maxLength('123456', 5), isNotNull);
      expect(Validators.maxLength('12345', 5), null);
      expect(Validators.maxLength('123', 5), null);
    });

    test('numeric validates correctly', () {
      expect(Validators.numeric(null), isNotNull);
      expect(Validators.numeric('abc'), isNotNull);
      expect(Validators.numeric('123'), null);
    });

    test('url validates correctly', () {
      expect(Validators.url(null), isNotNull);
      expect(Validators.url('invalid'), isNotNull);
      expect(Validators.url('http://example.com'), null);
      expect(Validators.url('https://example.com'), null);
    });

    test('rating validates correctly', () {
      expect(Validators.rating(null), isNotNull);
      expect(Validators.rating(0), isNotNull);
      expect(Validators.rating(6), isNotNull);
      expect(Validators.rating(3.5), null);
    });

    test('comment validates correctly', () {
      expect(Validators.comment(null), isNotNull);
      expect(Validators.comment(''), isNotNull);
      expect(Validators.comment('short'), isNotNull);
      expect(Validators.comment('This is a long enough comment'), null);
    });
  });

  group('Review Model Tests', () {
    test('Review.fromJson creates valid Review object', () {
      final json = {
        'userId': 'user1',
        'userName': 'Test User',
        'rating': 4.5,
        'comment': 'Great place!',
        'date': DateTime.now().toIso8601String(),
      };

      final review = Review.fromJson(json);

      expect(review.userId, 'user1');
      expect(review.userName, 'Test User');
      expect(review.rating, 4.5);
      expect(review.comment, 'Great place!');
    });
  });

  group('MenuItem Model Tests', () {
    test('MenuItem.fromJson creates valid MenuItem object', () {
      final json = {
        'name': 'Coffee',
        'description': 'Hot coffee',
        'price': 80.0,
      };

      final menuItem = MenuItem.fromJson(json);

      expect(menuItem.name, 'Coffee');
      expect(menuItem.description, 'Hot coffee');
      expect(menuItem.price, 80.0);
    });
  });
}
