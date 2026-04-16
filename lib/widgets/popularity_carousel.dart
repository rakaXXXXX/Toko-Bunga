import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class PopularityCarousel extends StatefulWidget {
  const PopularityCarousel({super.key});

  @override
  State<PopularityCarousel> createState() => _PopularityCarouselState();
}

class _PopularityCarouselState extends State<PopularityCarousel> {
  final List<Map<String, dynamic>> items = [
    {
      'image': 'assets/images/gift.jpg',
      'name': 'Spark',
      'price': '\$90',
      'rating': 5,
    },
    {
      'image': 'assets/images/decor.png',
      'name': 'The Glow',
      'price': '\$85',
      'rating': 4,
    },
    {
      'image': 'assets/images/wedding.jpg',
      'name': 'Elegant',
      'price': '\$120',
      'rating': 5,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Popularity",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10),
        CarouselSlider.builder(
          itemCount: items.length,
          options: CarouselOptions(
            height: 240,
            enlargeCenterPage: false,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            viewportFraction: 0.7,
            aspectRatio: 16 / 9,
            enableInfiniteScroll: true,
          ),
          itemBuilder: (context, index, realIdx) {
            final item = items[index];
            return _buildCard(item);
          },
        ),
      ],
    );
  }

  Widget _buildCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              item['image'],
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8C6CC9),
                  ),
                ),
                const SizedBox(height: 4),
                _buildStars(item['rating']),
                const SizedBox(height: 4),
                Text(
                  item['price'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStars(int rating) {
    return Row(
      children: List.generate(
        5,
        (index) => Icon(
          Icons.star,
          color: index < rating ? Colors.amber : Colors.grey,
          size: 18,
        ),
      ),
    );
  }
}
