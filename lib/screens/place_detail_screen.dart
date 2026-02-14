import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/place.dart';
import '../widgets/photo_gallery.dart';
import '../widgets/menu_section.dart';
import '../widgets/review_section.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar with image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: PhotoGallery(photos: place.photos),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {
                  // TODO: Add to favorites
                },
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {
                  // TODO: Share
                },
              ),
            ],
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Basic info
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and category
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              place.name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6C63FF).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              place.category,
                              style: const TextStyle(
                                color: Color(0xFF6C63FF),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ...place.petTypes.map((pet) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: Chip(
                                  label: Text(pet),
                                  backgroundColor: Colors.orange.withOpacity(0.1),
                                  side: BorderSide.none,
                                  labelStyle: const TextStyle(
                                    fontSize: 12,
                                  ),
                                ),
                              )),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Rating
                      Row(
                        children: [
                          RatingBarIndicator(
                            rating: place.rating,
                            itemBuilder: (context, _) => const Icon(
                              Icons.star,
                              color: Colors.amber,
                            ),
                            itemCount: 5,
                            itemSize: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${place.rating} (${place.reviews.length} รีวิว)',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Address
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 20,
                            color: Color(0xFF6C63FF),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              place.location.address,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _launchMaps(place.location),
                              icon: const Icon(Icons.directions),
                              label: const Text('นำทาง'),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                side: const BorderSide(color: Color(0xFF6C63FF)),
                                foregroundColor: const Color(0xFF6C63FF),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (place.contact.phone != null)
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _launchPhone(place.contact.phone!),
                                icon: const Icon(Icons.phone),
                                label: const Text('โทร'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF6C63FF),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Services
                if (place.services.isNotEmpty) ...[
                  const Divider(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'บริการ',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: place.services
                              .map((service) => Chip(
                                    label: Text(service),
                                    avatar: const Icon(
                                      Icons.check_circle,
                                      size: 16,
                                    ),
                                    backgroundColor:
                                        Colors.green.withOpacity(0.1),
                                    side: BorderSide.none,
                                  ))
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],

                // Opening hours
                if (place.openingHours != null) ...[
                  const Divider(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'เวลาเปิด-ปิด',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...place.openingHours!.entries.map((entry) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    entry.key,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    entry.value,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                ],

                // Menu/Products
                if (place.menu.isNotEmpty) ...[
                  const Divider(height: 32),
                  MenuSection(menuItems: place.menu),
                ],

                // Social media
                if (place.contact.facebook != null ||
                    place.contact.instagram != null ||
                    place.contact.website != null) ...[
                  const Divider(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'ติดตาม',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            if (place.contact.facebook != null)
                              IconButton(
                                onPressed: () => _launchUrl(
                                    'https://facebook.com/${place.contact.facebook}'),
                                icon: const Icon(Icons.facebook),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.blue.withOpacity(0.1),
                                  foregroundColor: Colors.blue,
                                ),
                              ),
                            const SizedBox(width: 8),
                            if (place.contact.instagram != null)
                              IconButton(
                                onPressed: () => _launchUrl(
                                    'https://instagram.com/${place.contact.instagram}'),
                                icon: const Icon(Icons.camera_alt),
                                style: IconButton.styleFrom(
                                  backgroundColor: Colors.pink.withOpacity(0.1),
                                  foregroundColor: Colors.pink,
                                ),
                              ),
                            const SizedBox(width: 8),
                            if (place.contact.website != null)
                              IconButton(
                                onPressed: () =>
                                    _launchUrl(place.contact.website!),
                                icon: const Icon(Icons.language),
                                style: IconButton.styleFrom(
                                  backgroundColor:
                                      Colors.green.withOpacity(0.1),
                                  foregroundColor: Colors.green,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                // Reviews
                const Divider(height: 32),
                ReviewSection(reviews: place.reviews, placeId: place.id),
                
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _launchMaps(PlaceLocation location) async {
    final url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${location.lat},${location.lng}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _launchPhone(String phone) async {
    final url = Uri.parse('tel:$phone');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _launchUrl(String urlString) async {
    final url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
