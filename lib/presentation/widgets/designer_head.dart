import 'package:flutter/material.dart';

class DesignerHeader extends StatelessWidget {
  final String designerName;
  final String designCount;

  const DesignerHeader({
    super.key,
    required this.designerName,
    required this.designCount,
  });

  @override
  Widget build(BuildContext context) {
    // NOTE: This widget is designed to be used inside a FlexibleSpaceBar
    return Container(
      color: Colors.black, // Background color for the header area
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Top Row: Icons
          const Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(Icons.search, color: Colors.white, size: 24),
              SizedBox(width: 16),
              Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 24),
            ],
          ),
          const SizedBox(height: 16),

          // Profile Picture and Info
          Row(
            children: [
              // Circular Profile Image Placeholder
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey, // Placeholder for image
                ),
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    designerName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    designCount,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}