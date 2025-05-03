import 'package:flutter/material.dart';
import 'views/login_screen.dart';
import 'views/register_screen.dart';
import 'views/forget_password_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechniHome',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE32636),
          primary: const Color(0xFFE32636),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all<Color>(Colors.black),
            foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
            padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
              const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.white,
          ),
          labelLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// Custom painter for the house logo
class HousePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    // Create the house shape path
    final path = Path();
    
    // Base rectangle (main part of house)
    path.moveTo(size.width * 0.3, size.height * 0.4);
    path.lineTo(size.width * 0.8, size.height * 0.4);
    path.lineTo(size.width * 0.8, size.height * 0.9);
    path.lineTo(size.width * 0.3, size.height * 0.9);
    path.close();

    // Draw the base
    canvas.drawPath(path, paint);

    // Draw the black part (shadow/depth)
    final shadowPath = Path();
    shadowPath.moveTo(size.width * 0.8, size.height * 0.4);
    shadowPath.lineTo(size.width * 0.9, size.height * 0.5);
    shadowPath.lineTo(size.width * 0.9, size.height * 1.0);
    shadowPath.lineTo(size.width * 0.8, size.height * 0.9);
    shadowPath.close();

    canvas.drawPath(shadowPath, paint);

    // Draw the windows
    // Window 1
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.45,
        size.height * 0.5,
        size.width * 0.1,
        size.height * 0.1,
      ),
      paint,
    );

    // Window 2
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.6,
        size.height * 0.5,
        size.width * 0.1,
        size.height * 0.1,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
