class Place {
  final String id;
  final String name;
  final String category;
  final List<String> petTypes;
  final PlaceLocation location;
  final PlaceContact contact;
  final List<MenuItem> menu;
  final List<String> services;
  final List<String> photos;
  final double rating;
  final List<Review> reviews;
  final Map<String, String>? openingHours;
  final DateTime lastUpdated;
  final List<String> dataSources;

  Place({
    required this.id,
    required this.name,
    required this.category,
    required this.petTypes,
    required this.location,
    required this.contact,
    required this.menu,
    required this.services,
    required this.photos,
    required this.rating,
    required this.reviews,
    this.openingHours,
    required this.lastUpdated,
    required this.dataSources,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      petTypes: List<String>.from(json['petTypes'] ?? []),
      location: PlaceLocation.fromJson(json['location'] ?? {}),
      contact: PlaceContact.fromJson(json['contact'] ?? {}),
      menu: (json['menu'] as List?)
              ?.map((item) => MenuItem.fromJson(item))
              .toList() ??
          [],
      services: List<String>.from(json['services'] ?? []),
      photos: List<String>.from(json['photos'] ?? []),
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviews: (json['reviews'] as List?)
              ?.map((review) => Review.fromJson(review))
              .toList() ??
          [],
      openingHours: json['openingHours'] != null
          ? Map<String, String>.from(json['openingHours'])
          : null,
      lastUpdated: DateTime.parse(
          json['lastUpdated'] ?? DateTime.now().toIso8601String()),
      dataSources: List<String>.from(json['dataSources'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'petTypes': petTypes,
      'location': location.toJson(),
      'contact': contact.toJson(),
      'menu': menu.map((item) => item.toJson()).toList(),
      'services': services,
      'photos': photos,
      'rating': rating,
      'reviews': reviews.map((review) => review.toJson()).toList(),
      'openingHours': openingHours,
      'lastUpdated': lastUpdated.toIso8601String(),
      'dataSources': dataSources,
    };
  }
}

class PlaceLocation {
  final double lat;
  final double lng;
  final String address;

  PlaceLocation({
    required this.lat,
    required this.lng,
    required this.address,
  });

  factory PlaceLocation.fromJson(Map<String, dynamic> json) {
    return PlaceLocation(
      lat: (json['lat'] ?? 0.0).toDouble(),
      lng: (json['lng'] ?? 0.0).toDouble(),
      address: json['address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lng': lng,
      'address': address,
    };
  }
}

class PlaceContact {
  final String? phone;
  final String? facebook;
  final String? instagram;
  final String? website;

  PlaceContact({
    this.phone,
    this.facebook,
    this.instagram,
    this.website,
  });

  factory PlaceContact.fromJson(Map<String, dynamic> json) {
    return PlaceContact(
      phone: json['phone'],
      facebook: json['facebook'],
      instagram: json['instagram'],
      website: json['website'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
      'facebook': facebook,
      'instagram': instagram,
      'website': website,
    };
  }
}

class MenuItem {
  final String name;
  final String description;
  final String? imageUrl;
  final double? price;

  MenuItem({
    required this.name,
    required this.description,
    this.imageUrl,
    this.price,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'],
      price: json['price']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'price': price,
    };
  }
}

class Review {
  final String userId;
  final String userName;
  final double rating;
  final String comment;
  final DateTime date;
  final List<String>? photos;

  Review({
    required this.userId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
    this.photos,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? 'Anonymous',
      rating: (json['rating'] ?? 0.0).toDouble(),
      comment: json['comment'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      photos: json['photos'] != null ? List<String>.from(json['photos']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'rating': rating,
      'comment': comment,
      'date': date.toIso8601String(),
      'photos': photos,
    };
  }
}
