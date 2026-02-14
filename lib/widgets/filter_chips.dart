import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/filter_provider.dart';
import '../providers/place_provider.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FilterProvider>(
      builder: (context, filterProvider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // Quick filter chips
              _buildFilterChip(
                context,
                label: 'ทั้งหมด',
                isSelected: !filterProvider.hasActiveFilters,
                onTap: () {
                  filterProvider.clearFilters();
                  context.read<PlaceProvider>().filterPlaces();
                },
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context,
                label: 'คาเฟ่',
                isSelected: filterProvider.selectedCategory == 'คาเฟ่',
                onTap: () {
                  final newCategory = filterProvider.selectedCategory == 'คาเฟ่'
                      ? null
                      : 'คาเฟ่';
                  filterProvider.setCategory(newCategory);
                  context.read<PlaceProvider>().filterPlaces(
                        category: filterProvider.selectedCategory,
                        petTypes: filterProvider.selectedPetTypes,
                        minRating: filterProvider.minRating,
                      );
                },
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context,
                label: 'ร้านอาหาร',
                isSelected: filterProvider.selectedCategory == 'ร้านอาหาร',
                onTap: () {
                  final newCategory =
                      filterProvider.selectedCategory == 'ร้านอาหาร'
                          ? null
                          : 'ร้านอาหาร';
                  filterProvider.setCategory(newCategory);
                  context.read<PlaceProvider>().filterPlaces(
                        category: filterProvider.selectedCategory,
                        petTypes: filterProvider.selectedPetTypes,
                        minRating: filterProvider.minRating,
                      );
                },
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context,
                label: 'โรงแรม',
                isSelected: filterProvider.selectedCategory == 'โรงแรม',
                onTap: () {
                  final newCategory = filterProvider.selectedCategory == 'โรงแรม'
                      ? null
                      : 'โรงแรม';
                  filterProvider.setCategory(newCategory);
                  context.read<PlaceProvider>().filterPlaces(
                        category: filterProvider.selectedCategory,
                        petTypes: filterProvider.selectedPetTypes,
                        minRating: filterProvider.minRating,
                      );
                },
              ),
              const SizedBox(width: 8),
              _buildFilterChip(
                context,
                label: 'คะแนนสูง',
                icon: Icons.star,
                isSelected: filterProvider.minRating >= 4,
                onTap: () {
                  final newRating = filterProvider.minRating >= 4 ? 0.0 : 4.0;
                  filterProvider.setMinRating(newRating);
                  context.read<PlaceProvider>().filterPlaces(
                        category: filterProvider.selectedCategory,
                        petTypes: filterProvider.selectedPetTypes,
                        minRating: filterProvider.minRating,
                      );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF6C63FF)
              : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: isSelected ? Colors.white : Colors.grey[700],
              ),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
