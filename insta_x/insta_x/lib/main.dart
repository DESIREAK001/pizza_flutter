import 'package:flutter/material.dart';
import 'services/appwrite_service.dart';
import 'screens/home_screen.dart';  // We'll create this next

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Appwrite (just access the singleton)
  final appwrite = AppwriteService();
  
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),  // Now using HomeScreen from home_screen.dart
    );
  }
}