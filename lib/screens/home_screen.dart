import 'package:flutter/material.dart';
import 'create_part_screen.dart';
import '../widgets/carparts_appbar.dart';

// Main screen of the application after successful login.
class HomeScreen extends StatelessWidget {

  // Stores the username of the logged-in user.
  final String username;

  const HomeScreen({
    super.key,
    required this.username,
  });

  // Builds the home screen layout.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // Displays the custom AppBar with user information.
      appBar: CarPartsAppBar(
        username: username,
      ),

      // Defines the centered layout and content size.
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                // Button for creating a new car part.
                SizedBox(
                  width: double.infinity,
                  height: 80,

                  child: ElevatedButton.icon(
                    onPressed: () {

                      // Navigates to CreatePartScreen.
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreatePartScreen(
                            username: username,
                          ),
                        ),
                      );
                    },

                    icon: const Icon(
                      Icons.add_circle_outline,
                      size: 30,
                    ),

                    label: const Text(
                      'Opret vare',
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Button for viewing existing car parts.
                SizedBox(
                  width: double.infinity,
                  height: 80,

                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Functionality not yet implemented.
                    },

                    icon: const Icon(
                      Icons.inventory_2_outlined,
                      size: 30,
                    ),

                    label: const Text(
                      'Se varer',
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}