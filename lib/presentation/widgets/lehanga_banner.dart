import 'package:flutter/material.dart';

class LehengaBanner extends StatelessWidget {
  const LehengaBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.pink.shade100, // Placeholder color for the banner background
        borderRadius: BorderRadius.circular(12),
        // Add the lehenga image as a background or part of a Stack
      ),
      child: Stack(
        children: [
          // Placeholder for the Lehanga Image
          // You would typically position an Image.asset or Image.network here

          // Text overlay on the left
          const Positioned(
            top: 20,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lehanga',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  'Collection',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          // 'View More' button
          Positioned(
            bottom: 20,
            left: 20,
            child: ElevatedButton(
              onPressed: () {
                // Handle navigation
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('View More'),
            ),
          ),
        ],
      ),
    );
  }
}