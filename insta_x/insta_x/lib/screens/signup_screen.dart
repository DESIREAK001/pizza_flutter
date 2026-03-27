import 'package:flutter/material.dart';
import '../services/appwrite_service.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget{
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState()=> _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController =  TextEditingController(); // We need a name for signup!
  final _formKey = GlobalKey<FormState>();
  final _appwriteService = AppwriteService();
  bool _isLoading = false;

  Future<void> _signup() async {
    if (_formKey.currentState!.validate()){
      setState(() {
        _isLoading = true;
      });

      try{
        // 1. Ask Appwrite to CREATE the account
        await _appwriteService.signUp(
          _emailController.text.trim(),
          _passwordController.text.trim(),
          _nameController.text.trim()
        );

        // 2. Automatically log them in right after!
        await _appwriteService.signIn(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );

        if (mounted){
          // 3. Go to Home Screen and clear the back arrow
          Navigator.pushAndRemoveUntil(
            context, 
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (Route<dynamic> route) => false,
          );
        }
      } catch (e){
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('signup failed: ${e. toString()}')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      } 
    }
  }

}

@override
void dispose(){
  _emailController.dispose();
  _passwordController.dispose();
  _nameController.dispose();
  super.dispose();
}

@override
Widget build(BuildContext){
  return Scaffold(
    appBar: AppBar(
      title: const Text('Sign Up'),
      backgroundColor: Colors.transparent,
      elevation: 0,
    ),
    body: SafeArea(
      child: SingleChildScrollView( // Allows scrolling if keyboard covers screen
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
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
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty){
                    return 'Please enter your email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return 'Please enter your password';
                  }
                  if (value.length < 8){
                    return 'Password must be atleast 8 characters long';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _signup,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Sign Up'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}