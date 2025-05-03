import 'package:flutter/material.dart' as material;
import 'package:flutter/widgets.dart';
import 'register_screen.dart';
import 'forget_password_screen.dart';
import 'home_screen.dart';

class LoginScreen extends material.StatefulWidget {
  const LoginScreen({super.key});

  @override
  material.State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends material.State<LoginScreen> {
  final _formKey = material.GlobalKey<material.FormState>();
  final _emailController = material.TextEditingController();
  final _passwordController = material.TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(material.BuildContext context) {
    return material.Scaffold(
      backgroundColor: const material.Color(0xFFE32636),
      body: material.SingleChildScrollView(
        child: material.Padding(
          padding: const material.EdgeInsets.all(20.0),
          child: material.Form(
            key: _formKey,
            child: material.Column(
              mainAxisAlignment: material.MainAxisAlignment.center,
              children: <Widget>[
                const material.SizedBox(height: 50),
                // Login hands illustration
                material.Image.asset(
                  'assets/images/login_hands.png',
                  height: 120,
                  fit: material.BoxFit.contain,
                ),
                const material.SizedBox(height: 30),
                const material.Text(
                  'Welcome Back',
                  style: material.TextStyle(
                    fontSize: 32,
                    fontWeight: material.FontWeight.bold,
                    color: material.Colors.white,
                  ),
                ),
                const material.SizedBox(height: 10),
                const material.Text(
                  'Sign in to continue',
                  style: material.TextStyle(
                    fontSize: 18,
                    color: material.Colors.white70,
                  ),
                ),
                const material.SizedBox(height: 30),
                // Email TextField
                material.TextFormField(
                  controller: _emailController,
                  keyboardType: material.TextInputType.emailAddress,
                  style: const material.TextStyle(color: material.Colors.black),
                  decoration: material.InputDecoration(
                    filled: true,
                    fillColor: material.Colors.white,
                    hintText: 'Email',
                    hintStyle: material.TextStyle(color: material.Colors.black.withOpacity(0.6)),
                    prefixIcon: const material.Icon(material.Icons.email, color: material.Colors.black),
                    border: material.OutlineInputBorder(
                      borderRadius: material.BorderRadius.all(material.Radius.circular(30)),
                      borderSide: material.BorderSide.none,
                    ),
                    contentPadding: const material.EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const material.SizedBox(height: 16),
                // Password TextField
                material.TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  style: const material.TextStyle(color: material.Colors.black),
                  decoration: material.InputDecoration(
                    filled: true,
                    fillColor: material.Colors.white,
                    hintText: 'Password',
                    hintStyle: material.TextStyle(color: material.Colors.black.withOpacity(0.6)),
                    prefixIcon: const material.Icon(material.Icons.lock_outline, color: material.Colors.black),
                    border: material.OutlineInputBorder(
                      borderRadius: material.BorderRadius.all(material.Radius.circular(30)),
                      borderSide: material.BorderSide.none,
                    ),
                    contentPadding: const material.EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const material.SizedBox(height: 10),
                // Forget Password Link
                material.Align(
                  alignment: material.Alignment.centerRight,
                  child: material.TextButton(
                    onPressed: () {
                      material.Navigator.push(
                        context,
                        material.MaterialPageRoute(
                          builder: (context) => const ForgetPasswordScreen(),
                        ),
                      );
                    },
                    child: const material.Text(
                      'Forget Password?',
                      style: material.TextStyle(
                        color: material.Color(0xFFFFD700), // Gold color
                        fontWeight: material.FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const material.SizedBox(height: 20),
                // Sign In Button
                material.ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Navigate to home screen if validation passes
                      material.Navigator.pushReplacement(
                        context,
                        material.MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    }
                  },
                  style: material.ElevatedButton.styleFrom(
                    backgroundColor: material.Colors.black,
                    foregroundColor: material.Colors.white,
                    minimumSize: const material.Size(double.infinity, 56),
                    padding: const material.EdgeInsets.symmetric(vertical: 16),
                    shape: material.RoundedRectangleBorder(
                      borderRadius: material.BorderRadius.circular(30),
                    ),
                  ),
                  child: const material.Text(
                    'Sign In',
                    style: material.TextStyle(fontSize: 18),
                  ),
                ),
                const material.SizedBox(height: 20),
                // Sign Up Link
                material.Row(
                  mainAxisAlignment: material.MainAxisAlignment.center,
                  children: <Widget>[
                    const material.Text(
                      'Don\'t have an account? ',
                      style: material.TextStyle(color: material.Colors.white),
                    ),
                    material.TextButton(
                      onPressed: () {
                        material.Navigator.pushReplacement(
                          context,
                          material.MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: const material.Text(
                        'Sign up',
                        style: material.TextStyle(
                          color: material.Colors.white,
                          fontWeight: material.FontWeight.bold,
                        ),
                      ),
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
