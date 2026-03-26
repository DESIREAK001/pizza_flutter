import 'package:flutter/material.dart';
import '../services/appwrite_service.dart';  // Note: '../' goes up one folder

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final appwrite = AppwriteService();
  String? userName;

  @override
  void initState() {
    super.initState();
    _checkUser();
  }

  Future<void> _checkUser() async {
    final user = await appwrite.getCurrentUser();
    setState(() {
      userName = user?.name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InstaX'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: userName != null ? () => appwrite.signOut() : null,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              userName != null 
                ? 'Welcome back, $userName! 👋' 
                : 'Hello Desire! Ready to build InstaX?',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 30),
            if (userName == null) ...[
              ElevatedButton(
                onPressed: _showAuthDialog,
                child: const Text('Sign In / Sign Up'),
              ),
            ] else ...[
              const Text('You\'re logged in!'),
              const SizedBox(height: 10),
              const Text('Next: Add post creation screen'),
            ],
          ],
        ),
      ),
    );
  }

  void _showAuthDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quick Auth Demo'),
        content: const Text('In a real app, you\'d have email/password or OAuth sign-in here'),
        actions: [
          TextButton(
            onPressed: () async {
              try {
                await appwrite.signIn('test@example.com', 'password123');
                if (mounted) {
                  Navigator.pop(context);
                  setState(() {});
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: $e')),
                );
              }
            },
            child: const Text('Demo Sign In'),
          ),
        ],
      ),
    );
  }
}