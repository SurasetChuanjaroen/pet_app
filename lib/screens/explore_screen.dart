import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/place_provider.dart';
import '../providers/filter_provider.dart';
import '../widgets/place_card.dart';
import '../widgets/filter_chips.dart';
import '../widgets/search_bar_widget.dart';
import 'place_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch places when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlaceProvider>().fetchPlaces();
    });
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header with search
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'ค้นหาสถานที่\nPet Friendly',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D3142),
                            height: 1.2,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.tune),
                        onPressed: _showFilterSheet,
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFF6C63FF).withOpacity(0.1),
                          foregroundColor: const Color(0xFF6C63FF),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const SearchBarWidget(),
                ],
              ),
            ),

            // Filter chips
            const FilterChips(),
            const SizedBox(height: 8),

            // Places list
            Expanded(
              child: Consumer<PlaceProvider>(
                builder: (context, placeProvider, child) {
                  if (placeProvider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (placeProvider.error != null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'เกิดข้อผิดพลาด',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () => placeProvider.fetchPlaces(),
                            child: const Text('ลองอีกครั้ง'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (placeProvider.filteredPlaces.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.pets,
                            size: 64,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'ไม่พบสถานที่',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => placeProvider.fetchPlaces(),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: placeProvider.filteredPlaces.length,
                      itemBuilder: (context, index) {
                        final place = placeProvider.filteredPlaces[index];
                        return PlaceCard(
                          place: place,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    PlaceDetailScreen(place: place),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'ตัวกรอง',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.read<FilterProvider>().clearFilters();
                    context.read<PlaceProvider>().filterPlaces();
                  },
                  child: const Text('ล้าง'),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Consumer<FilterProvider>(
                builder: (context, filterProvider, child) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category filter
                      const Text(
                        'ประเภทสถานที่',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['คาเฟ่', 'ร้านอาหาร', 'โรงแรม', 'สปา', 'อื่นๆ']
                            .map((category) => ChoiceChip(
                                  label: Text(category),
                                  selected: filterProvider.selectedCategory == category,
                                  onSelected: (selected) {
                                    filterProvider.setCategory(selected ? category : null);
                                  },
                                ))
                            .toList(),
                      ),

                      const SizedBox(height: 24),

                      // Pet type filter
                      const Text(
                        'ประเภทสัตว์เลี้ยง',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['สุนัข', 'แมว', 'กระต่าย', 'นก']
                            .map((pet) => FilterChip(
                                  label: Text(pet),
                                  selected: filterProvider.selectedPetTypes.contains(pet),
                                  onSelected: (selected) {
                                    filterProvider.togglePetType(pet);
                                  },
                                ))
                            .toList(),
                      ),

                      const SizedBox(height: 24),

                      // Rating filter
                      const Text(
                        'คะแนนขั้นต่ำ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: filterProvider.minRating,
                              min: 0,
                              max: 5,
                              divisions: 10,
                              label: filterProvider.minRating.toStringAsFixed(1),
                              onChanged: (value) {
                                filterProvider.setMinRating(value);
                              },
                            ),
                          ),
                          SizedBox(
                            width: 50,
                            child: Text(
                              filterProvider.minRating.toStringAsFixed(1),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Distance filter
                      const Text(
                        'ระยะทางสูงสุด (กม.)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Slider(
                              value: filterProvider.maxDistance,
                              min: 1,
                              max: 50,
                              divisions: 49,
                              label: '${filterProvider.maxDistance.toInt()} กม.',
                              onChanged: (value) {
                                filterProvider.setMaxDistance(value);
                              },
                            ),
                          ),
                          SizedBox(
                            width: 60,
                            child: Text(
                              '${filterProvider.maxDistance.toInt()} กม.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          // Apply button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: Consumer2<FilterProvider, PlaceProvider>(
                builder: (context, filterProvider, placeProvider, child) {
                  return ElevatedButton(
                    onPressed: () {
                      placeProvider.filterPlaces(
                        category: filterProvider.selectedCategory,
                        petTypes: filterProvider.selectedPetTypes,
                        minRating: filterProvider.minRating,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'ใช้ตัวกรอง',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
