import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../widgets/carparts_appbar.dart';
import '../models/post.dart';

// Screen for creating a new car part.
class CreatePartScreen extends StatefulWidget {
  final String username;

  const CreatePartScreen({super.key, required this.username});

  @override
  State<CreatePartScreen> createState() => _CreatePartScreenState();
}

// Manages the state and functionality of the car part creation screen.
class _CreatePartScreenState extends State<CreatePartScreen> {

  // Controllers for the product input fields.
  final TextEditingController vinController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  // Stores the selected product condition and available options.
  String? selectedCondition;

  final List<String> conditions = ['Som ny', 'God stand', 'Renoveret'];

  // Converts the selected condition into the value expected by the API.
  int getProductState() {
    switch (selectedCondition) {
      case 'Som ny':
        return 0;

      case 'God stand':
        return 1;

      case 'Renoveret':
        return 2;

      default:
        return -1;
    }
  }

  // Releases the controllers when the screen is disposed.
  @override
  void dispose() {
    vinController.dispose();
    brandController.dispose();
    modelController.dispose();
    yearController.dispose();
    titleController.dispose();
    priceController.dispose();

    super.dispose();
  }

  // Builds the car part creation screen.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // Displays the custom AppBar with a back button.
      appBar: CarPartsAppBar(
        username: widget.username,
        showBackButton: true,
      ),

      // Defines the scrollable form layout.
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),

            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // Screen title.
                  const Text(
                    'Opret ny reservedel',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // VIN input field and camera button.
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: vinController,
                          decoration: const InputDecoration(
                            hintText: 'Indtast stelnummer',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      IconButton(
                        onPressed: () {
                          // Camera functionality not yet implemented.
                        },

                        icon: const Icon(Icons.camera_alt, size: 30),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Product title input field.
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Overskrift',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Vehicle brand input field.
                  TextField(
                    controller: brandController,
                    decoration: const InputDecoration(
                      labelText: 'Brand',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Vehicle model input field.
                  TextField(
                    controller: modelController,
                    decoration: const InputDecoration(
                      labelText: 'Model',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Vehicle production year input field.
                  TextField(
                    controller: yearController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Year',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Image upload button with placeholder functionality.
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Billedupload tilføjes senere'),
                        ),
                      );
                    },

                    icon: const Icon(Icons.add_a_photo),
                    label: const Text('Tilføj billede'),
                  ),

                  const SizedBox(height: 20),

                  // Dropdown menu for selecting the product condition.
                  DropdownButtonFormField<String>(
                    initialValue: selectedCondition,

                    decoration: const InputDecoration(
                      labelText: 'Varens stand',
                      border: OutlineInputBorder(),
                    ),

                    items: conditions.map((condition) {
                      return DropdownMenuItem(
                        value: condition,
                        child: Text(condition),
                      );
                    }).toList(),

                    // Updates the selected condition.
                    onChanged: (value) {
                      setState(() {
                        selectedCondition = value;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // Product price input field.
                  TextField(
                    controller: priceController,

                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                    decoration: const InputDecoration(
                      labelText: 'Pris',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Button for validating and submitting the product data.
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton.icon(
                      onPressed: () async {

                        // Converts input values into the required data types.
                        final price = double.tryParse(
                          priceController.text.replaceAll(',', '.'),
                        );

                        final year = int.tryParse(yearController.text);
                        final state = getProductState();

                        // Validates the required product information.
                        if (vinController.text.trim().isEmpty ||
                            titleController.text.trim().isEmpty ||
                            brandController.text.trim().isEmpty ||
                            modelController.text.trim().isEmpty ||
                            price == null ||
                            !price.isFinite ||
                            price < 0 ||
                            year == null ||
                            year <= 0 ||
                            state == -1) {

                          // Displays a message if the input is invalid.
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Udfyld alle felter korrekt'),
                            ),
                          );

                          return;
                        }

                        try {
                          // Creates a Post object using the validated input.
                          final post = Post(
                            title: titleController.text.trim(),
                            price: price,
                            state: state,
                            vin: vinController.text.trim(),
                            brand: brandController.text.trim(),
                            model: modelController.text.trim(),
                            year: year,
                          );

                          // Sends the Post object to the API.
                          final apiService = ApiService();

                          bool result = await apiService.createPost(post);

                          // Handles the response from the API.
                          if (result == true) {
                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Reservedelen er oprettet'),
                              ),
                            );

                            debugPrint('Reservedelen er oprettet');
                          } else {
                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Kunne ikke oprette reservedelen',
                                ),
                              ),
                            );

                            debugPrint('Kunne ikke oprette reservedelen');
                          }
                        } catch (e) {
                          // Logs exceptions during the API request.
                          debugPrint('API fejl: $e');
                        }
                      },

                      icon: const Icon(Icons.check_circle),

                      label: const Text(
                        'Opret vare',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}