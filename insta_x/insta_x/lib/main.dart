import 'package:flutter/material.dart';
import 'services/appwrite_service.dart';
import 'package:appwrite/models.dart' as models;
import 'screens/home_screen.dart';
import 'screens/login_screen.dart'; // We imported our new login screen!


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //Initialie Appwrite
  AppwriteService();

  runApp(const MainApp());
}

class MainApp extends StatefulWidget{
  const MainApp({super.key});

  @override
  State<MainApp> createState()=> _MainAppState();
}

class _MainAppState extends State<MainApp>{
  final AppwriteService _appwriteService = AppwriteService();
  bool _isLoading = true;
  models.User? _currentUser;

  @override
  void initState(){
    super.initState();
    _checkAuth(); //check auth as soon as the app starts
  }

  Future<void> _checkAuth() async {
    try{
      final user = await _appwriteService.getCurrentUser();
      setState(() {
        _currentUser = user;
        _isLoading = false;
      });
    } catch (e){
      setState(() {
        _isLoading = false; // No user, stop loading
      });
    }
  }

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'InstaX',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      // If loading, show spinner. Else, if we have a user show Home, else show Login.
      home: _isLoading
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : (_currentUser != null ? const HomeScreen() : const LoginScreen()),
    );
  }
}
