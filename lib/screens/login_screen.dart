import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'home_screen.dart';
import '../models/LoginRequest.dart';

// LoginScreen er den første skærm, brugeren ser.
class LoginScreen extends StatefulWidget {
  // Constructor til LoginScreen.
  // super.key bruges af Flutter til at identificere widgets.
  const LoginScreen({super.key});

  // Opretter den State-klasse, der hører til LoginScreen.
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Denne klasse indeholder login-skærmens funktionalitet.
class _LoginScreenState extends State<LoginScreen> {
  final ApiService apiService = ApiService();
  // Controller til brugernavn.
  final TextEditingController usernameController = TextEditingController();

  // Controller til adgangskode.
  final TextEditingController passwordController = TextEditingController();

  // dispose() kaldes, når denne State fjernes permanent, så vi ikke bliver ved med at køre
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  // build() opbygger det visuelle indhold på login-skærmen.
  @override
  Widget build(BuildContext context) {
    // Scaffold danner grundstrukturen for siden.
    return Scaffold(
      // Sætter baggrundsfarven til grå, vi kan lave [100] eller lignende og gøre den lysere
      backgroundColor: Colors.grey,

      // Center placerer login-boksen i midten af skærmen.
      body: Center(
        // Container bruges til at samle login-elementerne
        child: Container(
          // Login-boksen får en bredde på 400 pixels.
          width: 400,

          // Laver 30 pixels afstand
          padding: const EdgeInsets.all(30),

          // BoxDecoration bruges til at bestemme, hvordan vores Container skal se ud.
          decoration: BoxDecoration(
            // Sætter boksens baggrundsfarve til hvid.
            color: Colors.white,
          ),

          // Column placerer login-elementerne lodret.
          child: Column(
            // MainAxisSize.min betyder, at Column kun, fylder den nødvendige højde til sit indhold.
            mainAxisSize: MainAxisSize.min,

            children: [
              // Navnet, i top af login
              const Text(
                'CarParts Mobile',

                // TextStyle bestemmer tekstens udseende.
                style: TextStyle(
                  // Skriftstørrelse.
                  fontSize: 32,

                  // Gør teksten fed.
                  fontWeight: FontWeight.bold,

                  // Giver teksten en blå farve.
                  color: Colors.blue,
                ),
              ),

              // Laver 30 pixels afstand
              const SizedBox(height: 30),

              // TextField til brugernavn
              TextField(
                // Forbinder tekstfeltet med usernameController.
                controller: usernameController,

                // InputDecoration bestemmer tekstfeltets udseende.
                decoration: const InputDecoration(
                  // Viser teksten "Brugernavn" ved feltet.
                  labelText: 'Brugernavn',

                  // Viser et personikon i venstre side af feltet.
                  prefixIcon: Icon(Icons.person),

                  // Laver en synlig ramme omkring tekstfeltet.
                  border: OutlineInputBorder(),
                ),
              ),

              // Afstand mellem brugernavn og adgangskode.
              const SizedBox(height: 20),

              //tekstfelt til adgangskode
              TextField(
                // Forbinder feltet med passwordController.
                controller: passwordController,

                // obscureText: true skjuler bogstaver og viser prikker,
                obscureText: true,

                decoration: const InputDecoration(
                  // Feltets navn.
                  labelText: 'Adgangskode',

                  // Viser et hængelåsikon.
                  prefixIcon: Icon(Icons.lock),

                  // Ramme omkring tekstfeltet.
                  border: OutlineInputBorder(),
                ),
              ),

              // Afstand mellem adgangskode og login-knap.
              const SizedBox(height: 30),

              // SizedBox bestemmer knappens størrelse.
              SizedBox(
                // double.infinity betyder, at knappen, fylder hele den tilgængelige bredde.
                width: double.infinity,

                // Knappen får en fast højde på 50 pixels.
                height: 50,

                // ElevatedButton opretter en knap.
                child: ElevatedButton(
                  // onPressed bliver kaldt, logind
                  onPressed: () async {
                    LoginRequest loginRequest = LoginRequest(
                      username: usernameController.text,
                      password: passwordController.text,
                    );

                    try {
                      // Kontrollerer, om brugeren har udfyldt, både brugernavn og adgangskode.
                      bool isValid = await apiService.isCredentialsValid(
                        loginRequest,
                      );
                      if (isValid) {
                        // Navigator bruges til at skifte, mellem forskellige skærme.
                        //
                        // push() åbner HomeScreen oven på LoginScreen.
                        Navigator.push(
                          context,

                          // MaterialPageRoute opretter en rute, til den skærm, vi ønsker at åbne.
                          MaterialPageRoute(
                            // builder opretter vores HomeScreen.
                            // Vi sender brugernavnet videre, så det kan vises i vores AppBar.
                            builder: (context) =>
                                HomeScreen(username: usernameController.text),
                          ),
                        );
                      } else {
                        // fejl besked hvis ikke korrekt bruger
                        ScaffoldMessenger.of(context).showSnackBar(
                          // SnackBar vises i bunden af skærmen, og giver beskeden fra tekst
                          SnackBar(
                            content: Text(
                              //'Forkert brugernavn eller adgangskode. Prøv igen.',
                              'Username: ${usernameController.text} Password: ${passwordController.text}',
                            ),
                          ),
                        );
                      }
                    } catch (e) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text('Login-fejl: $e')));
                    }
                  },

                  // Teksten på login-knappen.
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
