import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'injection_container.dart' as di; // di for Dependency Injection
import 'presentation/pages/home_design_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize all dependencies (Repositories, Data Sources, Use Cases, BLoCs)
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Design Showcase App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Montserrat', // Example font
      ),
      // The HomeDesignPage contains the BlocProvider which is initialized
      // using GetIt (sl) and triggers the initial FetchHomeDesignData event.
      home: const HomeDesignPage(),
    );
  }
}