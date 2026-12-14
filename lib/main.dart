import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

// Entry point of the application.
void main() {
  runApp(const MyApp());
}

// Root widget of the CarParts application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CarParts',

      // Disables the debug banner.
      debugShowCheckedModeBanner: false,

      // Defines the application's theme and color scheme.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),

      // Sets the login screen as the initial screen.
      home: const LoginScreen(),
    );
  }
}