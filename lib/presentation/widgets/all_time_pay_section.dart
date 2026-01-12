import 'package:flutter/material.dart';

class AllTimePaySection extends StatelessWidget {
  const AllTimePaySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: const Color(0xFF6B8E23), // Olive Green (Adjust color)
          borderRadius: BorderRadius.circular(12),
          // You may need to add a background image/texture here
        ),
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Text Content on the left
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'ALL TIME PAY',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Save 10% on all orders.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Image/Icon placeholder on the right
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.monetization_on, color: Color(0xFF6B8E23), size: 40),
            ),
          ],
        ),
      ),
    );
  }
}