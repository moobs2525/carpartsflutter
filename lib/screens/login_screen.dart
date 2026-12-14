import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'home_screen.dart';
import '../models/LoginRequest.dart';

// Initial login screen of the application.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Manages the state and functionality of the login screen.
class _LoginScreenState extends State<LoginScreen> {
  final ApiService apiService = ApiService();

  // Controllers for username and password input.
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Releases the controllers when the screen is disposed.
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  // Builds the login screen layout.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,

      // Defines the centered login container.
      body: Center(
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              // Application title.
              const Text(
                'CarParts Mobile',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 30),

              // Username input field.
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Brugernavn',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Password input field with hidden characters.
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Adgangskode',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              // Login button and authentication process.
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  onPressed: () async {

                    // Creates a login request using the entered credentials.
                    LoginRequest loginRequest = LoginRequest(
                      username: usernameController.text,
                      password: passwordController.text,
                    );

                    try {
                      // Validates the credentials through the API.
                      bool isValid = await apiService.isCredentialsValid(
                        loginRequest,
                      );

                      if (isValid) {
                        // Navigates to HomeScreen after successful login.
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                HomeScreen(username: usernameController.text),
                          ),
                        );
                      } else {
                        // Displays an error message if authentication fails.
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              //'Forkert brugernavn eller adgangskode. Prøv igen.',
                              'Username: ${usernameController.text} Password: ${passwordController.text}',
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      // Handles exceptions during the login process.
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Login-fejl: $e')));
                    }
                  },

                  child: const Text('Log ind', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}