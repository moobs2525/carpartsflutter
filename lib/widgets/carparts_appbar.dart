import 'package:flutter/material.dart';

import '../services/api_service.dart';

// Custom reusable AppBar for the CarParts application.
class CarPartsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String username;
  final bool showBackButton;

  // Constructor for the custom AppBar.
  const CarPartsAppBar({
    super.key,
    required this.username,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    ApiService apiService = new ApiService();

    return AppBar(
      // Defines the AppBar colors and back button visibility.
      backgroundColor: Colors.blue[800],
      foregroundColor: Colors.white,
      automaticallyImplyLeading: showBackButton,

      // Defines the application title and text style.
      title: const Text(
        'CarParts Mobile',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      // Displays user information and logout functionality.
      actions: [
        const Icon(Icons.account_circle),
        const SizedBox(width: 8),
        Text(username),
        const SizedBox(width: 20),

        // Handles the logout process.
        TextButton.icon(
          onPressed: () async {
            try {
              bool logoutSuccess = await apiService.logout();

              if (logoutSuccess) {
                // Returns to the login screen after successful logout.
                Navigator.of(context).popUntil(
                      (route) => route.isFirst,
                );
              } else {
                // Displays an error message if logout fails.
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Logout mislykkedes. Prøv igen.'),
                  ),
                );
              }
            } catch (e) {
              // Placeholder for exception handling.
            }
          },

          icon: const Icon(
            Icons.logout,
            color: Colors.white,
          ),

          label: const Text(
            'Log ud',
            style: TextStyle(color: Colors.white),
          ),
        ),

        const SizedBox(width: 15),
      ],
    );
  }

  // Defines the preferred height of the AppBar.
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}