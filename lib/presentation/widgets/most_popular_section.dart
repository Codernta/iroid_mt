import 'package:flutter/material.dart';
import '../../domain/entities/design_entity.dart';

class MostPopularSection extends StatelessWidget {
  final List<DesignEntity> designs;

  const MostPopularSection({super.key, required this.designs});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320, // Adjusted height to accommodate card content
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: designs.length,
        itemBuilder: (context, index) {
          final design = designs[index];
          return Padding(
            padding: EdgeInsets.only(left: index == 0 ? 16.0 : 12.0),
            child: _DesignCard(design: design),
          );
        },
      ),
    );
  }
}

class _DesignCard extends StatelessWidget {
  final DesignEntity design;

  const _DesignCard({required this.design});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200, // Card width
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Image with Favorite Icon and Gradient
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade300,
                    image: DecorationImage(
                      image: AssetImage(design.imageUrl), // Use AssetImage for dummy
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Gradient Overlay (for the dark shadow at the bottom of the image)
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.0),
                        Colors.black.withOpacity(0.4),
                      ],
                      stops: const [0.6, 1.0],
                    ),
                  ),
                ),
                // Favorite Icon
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white54,
                    ),
                    child: const Icon(Icons.favorite_border, color: Colors.black, size: 20),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // 2. Details
          Text(
            design.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),

          // Price Row
          Row(
            children: [
              Text(
                design.price,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(width: 8),
              Text(
                design.oldPrice,
                style: const TextStyle(
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),

          // Rating Row
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 14),
              const SizedBox(width: 4),
              Text(
                '${design.rating} (${design.reviews} Reviews)',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}