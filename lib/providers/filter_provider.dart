import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  String? _selectedCategory;
  List<String> _selectedPetTypes = [];
  double _minRating = 0;
  double _maxDistance = 10; // km

  String? get selectedCategory => _selectedCategory;
  List<String> get selectedPetTypes => _selectedPetTypes;
  double get minRating => _minRating;
  double get maxDistance => _maxDistance;

  void setCategory(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void togglePetType(String petType) {
    if (_selectedPetTypes.contains(petType)) {
      _selectedPetTypes.remove(petType);
    } else {
      _selectedPetTypes.add(petType);
    }
    notifyListeners();
  }

  void setMinRating(double rating) {
    _minRating = rating;
    notifyListeners();
  }

  void setMaxDistance(double distance) {
    _maxDistance = distance;
    notifyListeners();
  }

  void clearFilters() {
    _selectedCategory = null;
    _selectedPetTypes = [];
    _minRating = 0;
    _maxDistance = 10;
    notifyListeners();
  }

  bool get hasActiveFilters {
    return _selectedCategory != null ||
           _selectedPetTypes.isNotEmpty ||
           _minRating > 0 ||
           _maxDistance < 10;
  }
}
