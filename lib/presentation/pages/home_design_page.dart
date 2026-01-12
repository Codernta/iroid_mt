import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart'; // Ensure you have get_it package

import '../../domain/entities/design_entity.dart';
import '../../injection_container.dart';
import '../bloc/home_design_bloc.dart';
import '../bloc/home_design_event.dart';
import '../bloc/home_design_state.dart';
import '../widgets/all_time_pay_section.dart';
import '../widgets/category_section.dart';

import '../widgets/designer_head.dart';
import '../widgets/lehanga_banner.dart';
import '../widgets/most_popular_section.dart';
import '../widgets/top_saved_section.dart';
import '../widgets/the_breezy_cotton_section.dart';

class HomeDesignPage extends StatelessWidget {
  const HomeDesignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeDesignBloc>()..add(FetchHomeDesignData()),
      child: const HomeDesignView(),
    );
  }
}

class HomeDesignView extends StatelessWidget {
  const HomeDesignView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeDesignBloc, HomeDesignState>(
        builder: (context, state) {
          if (state is HomeDesignLoading || state is HomeDesignInitial) {
            // Placeholder for a loading spinner
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeDesignError) {
            // Placeholder for an error message and retry button
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  ElevatedButton(
                    onPressed: () => context.read<HomeDesignBloc>().add(FetchHomeDesignData()),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is HomeDesignLoaded) {
            final data = state.screenData;
            return _buildDesignContent(context, data);
          }
          return Container(); // Should not happen
        },
      ),
    );
  }

  Widget _buildDesignContent(BuildContext context, ScreenDataEntity data) {
    // This is the main scrollable view structure
    return CustomScrollView(
      slivers: <Widget>[
        // 1. App Bar/Header Area
        SliverAppBar(
          // Customize the app bar to match the design (black background, icons)
          backgroundColor: Colors.black,
          pinned: true,
          expandedHeight: 180.0, // Adjust as needed
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: EdgeInsets.zero,
            centerTitle: true,
            title: Padding(
              padding: const EdgeInsets.only(top: 40.0),
              child: DesignerHeader(
                designerName: 'Arya Nair',
                designCount: '48 Designs',
                // Placeholder for background image/gradient
              ),
            ),
          ),
        ),

        // 2. Main Content
        SliverList(
          delegate: SliverChildListDelegate(
            [
              // Category Section
              CategorySection(categories: data.categories),
              const SizedBox(height: 16),

              // Most Popular Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text('Most Popular', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              MostPopularSection(designs: data.mostPopular),
              const SizedBox(height: 24),

              // All Time Pay Section (The green magazine-style block)
              const AllTimePaySection(),
              const SizedBox(height: 24),

              // Lehenga Banner Section
              const LehengaBanner(),
              const SizedBox(height: 24),

              // Top Saved Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text('Top Saved', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              TopSavedSection(designs: data.topSaved),
              const SizedBox(height: 24),

              // The Breezy Cotton Section (Full-width banner with text on right)
              const TheBreezyCottonSection(),
              const SizedBox(height: 24),

              // Floral Section (The final bottom banner)
              // NOTE: This can be a simple image-based widget
              _buildFloralBanner(),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ],
    );
  }

  // Example for a simple bottom banner widget
  Widget _buildFloralBanner() {
    return Container(
      height: 300,
      width: double.infinity,
      color: Colors.brown.shade100, // Placeholder color
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
                      const Text(
          'FLORAL',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 30),
        ],
      ),
    ),
    );
  }
}