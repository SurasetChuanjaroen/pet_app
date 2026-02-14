import 'package:flutter/material.dart';
import '../models/place.dart';
import '../services/places_service.dart';

class PlaceProvider extends ChangeNotifier {
  final PlacesService _placesService = PlacesService();
  
  List<Place> _allPlaces = [];
  List<Place> _filteredPlaces = [];
  Place? _selectedPlace;
  bool _isLoading = false;
  String? _error;

  List<Place> get allPlaces => _allPlaces;
  List<Place> get filteredPlaces => _filteredPlaces;
  Place? get selectedPlace => _selectedPlace;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchPlaces() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _allPlaces = await _placesService.fetchPlaces();
      _filteredPlaces = _allPlaces;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNearby(double lat, double lng, {double radius = 5000}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _allPlaces = await _placesService.searchNearby(lat, lng, radius: radius);
      _filteredPlaces = _allPlaces;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterPlaces({
    String? category,
    List<String>? petTypes,
    double? minRating,
  }) {
    _filteredPlaces = _allPlaces.where((place) {
      bool matchesCategory = category == null || 
                            category.isEmpty || 
                            place.category == category;
      
      bool matchesPetType = petTypes == null || 
                           petTypes.isEmpty ||
                           petTypes.any((pet) => place.petTypes.contains(pet));
      
      bool matchesRating = minRating == null || place.rating >= minRating;

      return matchesCategory && matchesPetType && matchesRating;
    }).toList();
    
    notifyListeners();
  }

  void searchPlaces(String query) {
    if (query.isEmpty) {
      _filteredPlaces = _allPlaces;
    } else {
      _filteredPlaces = _allPlaces.where((place) {
        return place.name.toLowerCase().contains(query.toLowerCase()) ||
               place.category.toLowerCase().contains(query.toLowerCase()) ||
               place.location.address.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void selectPlace(Place place) {
    _selectedPlace = place;
    notifyListeners();
  }

  void clearSelection() {
    _selectedPlace = null;
    notifyListeners();
  }

  Future<void> addReview(String placeId, Review review) async {
    try {
      await _placesService.addReview(placeId, review);
      // Refresh the place data
      final placeIndex = _allPlaces.indexWhere((p) => p.id == placeId);
      if (placeIndex != -1) {
        // In a real app, you'd fetch updated data from the server
        _allPlaces[placeIndex].reviews.add(review);
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
