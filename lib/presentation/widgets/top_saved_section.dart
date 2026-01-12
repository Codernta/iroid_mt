import 'package:flutter/material.dart';
import '../../domain/entities/design_entity.dart';
import 'most_popular_section.dart';

class TopSavedSection extends StatelessWidget {
  final List<DesignEntity> designs;

  const TopSavedSection({super.key, required this.designs});

  @override
  Widget build(BuildContext context) {
    // Reusing the same card structure for consistency, adjust if the UI is different
    return MostPopularSection(designs: designs);
  }
}

// NOTE: If the visual style of "Top Saved" items is different,
// you would implement a new ListView.builder here
// with a custom card widget (e.g., _TopSavedCard).