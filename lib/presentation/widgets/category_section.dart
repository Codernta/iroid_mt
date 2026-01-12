import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  final List<String> categories;

  const CategorySection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      height: 60, // Height for the horizontal list
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          // Determine if this is the active category (e.g., first one is active)
          final isActive = index == 0;

          return Padding(
            padding: EdgeInsets.only(left: index == 0 ? 16.0 : 8.0, right: 8.0),
            child: Chip(
              label: Text(
                category,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: isActive ? Colors.black : Colors.grey.shade200,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isActive ? Colors.black : Colors.grey.shade400,
                  width: 1,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}