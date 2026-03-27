import 'package:flutter/material.dart';
import '../services/appwrite_service.dart';
import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>{
  // these controllers grab the text the user inputs
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // this key helps validate the form (make sure fields aren't empty)
  final _formKey = GlobalKey<FormState>(); // The GlobalKey<FormState> is essential for accessing the form's current state and validating its fields.
  final _appwriteService = AppwriteService();

  // A variable to show a loading spinner while waiting for Appwrite
  bool _isLoading = false;

  Future<void> _login() async {
    // 1. Check if the form is valid
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true; // Show loading spinner
      });

      try {
        // 2. Ask Appwrite to sign the user in
        await _appwriteService.signIn(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );

        if (mounted) {
          // 3. If successful, go to the HomeScreen!
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }

      } catch (e) {
        if (mounted){
          // 4. If it fails (wrong password, etc.), show an error message at the bottom
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('login failed: ${e.toString()}')),
            );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false; // Hide loading spinner when finished
          });
        }
      }
    }
 
  }

}

// Always dispose controllers when the screen closes to save memory!
@override
void dispose(){
  _emailController.dispose();
  _passwordController.dispose();
  super.dispose();
}

@override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'InstaX',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordControllerler,
                  obscureText: true, // Hides the password with dots
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator() // Show spinner
                      : const Text('Log In'), // Show text
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        // Navigate to the Signup Screen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupScreen(),
                          ),
                        );
                      },
                      child: const Text('Sign up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}