import 'package:flutter/material.dart';
import 'create_part_screen.dart';
import '../widgets/carparts_appbar.dart';

import '../services/api_service.dart';


// HomeScreen er vores forside, dd
class HomeScreen extends StatelessWidget {

  // Gemmer brugernavnet på den bruger, der er logget ind.
    final String username;


  // Constructor til HomeScreen.
  //
  // super.key bruges af Flutter til at identificere widgets.
  // required betyder, at vi SKAL sende et username med, når vi opretter en HomeScreen.
  const HomeScreen({
    super.key,
    required this.username,
  });


  // build() er den metode, Flutter bruger til at opbygge det visuelle indhold på skærmen.
  @override
  Widget build(BuildContext context) {

    // Scaffold danner grundstrukturen for vores side.
    return Scaffold(

      // Sætter sidens baggrundsfarve til grå.
      backgroundColor: Colors.white,


      // Her indsætter vi vores egen CarPartsAppBar.
      appBar: CarPartsAppBar(
        username: username,
      ),


      // BODY - forsidens hoved indhold
      body: Center( // Center placerer sit child i midten

        
        child: ConstrainedBox(

          // Begrænser indholdets maksimale bredde til 400 pixels.
          constraints: const BoxConstraints(maxWidth: 400),

          child: Padding(// Padding laver indvendig afstand omkring indholdet.

            
            
            // EdgeInsets.all(20) betyder, at der kommer 20 pixels afstand på alle fire sider.
            padding: const EdgeInsets.all(20),

            child: Column(// Column placerer sine children lodret.

              
              // MainAxisAlignment.center betyder, at indholdet bliver centreret langs Columns lodrette akse.
              mainAxisAlignment: MainAxisAlignment.center,

              // children er en liste over de widgets, der skal placeres inde i vores Column.
              children: [
                
                // SizedBox bruges her til at bestemme størrelsen på vores knap.
                SizedBox(

                  // double.infinity betyder, at knappen forsøger at fylde hele den tilgængelige bredde.
                  width: double.infinity,

                  // Knappen får en fast højde på 80 pixels.
                  height: 80,

                  // ElevatedButton.icon opretter en knap, som både indeholder et ikon og en tekst.
                  child: ElevatedButton.icon(

                    // onPressed bestemmer, hvad der sker, når brugeren trykker på knappen.
                    onPressed: () {

                      // Navigator bruges til at skifte mellem forskellige skærme i Flutter.
                      Navigator.push(
                        context,

                        // MaterialPageRoute opretter en rute til den skærm, vi ønsker at åbne.
                        MaterialPageRoute(

                          // builder opretter den nye skærm.
                          builder: (context) => CreatePartScreen(
                            username: username,
                          ),
                        ),
                      );
                    },

                    // Ikonet, der vises på knappen.
                    icon: const Icon(Icons.add_circle_outline,

                      // Bestemmer ikonets størrelse.
                      size: 30,
                    ),

                    // Teksten, der vises på knappen.
                    label: const Text('Opret vare',
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ),


                // Opretter et tomt område på 30 pixels mellem de to knapper.
                const SizedBox(height: 30),
                
                // Opretter endnu en knap 
                SizedBox(

                  // Fylder den tilgængelige bredde.
                  width: double.infinity,

                  // Fast højde på 80 pixels.
                  height: 80,

                  child: ElevatedButton.icon(

                    // Denne funktion bliver kaldt,
                    // når brugeren trykker på "Se varer".
                    onPressed: () {

                      //vi har ikke lavet den endnu
                    },

                    // Ikon, der forestiller et lager/inventar.
                    icon: const Icon(
                      Icons.inventory_2_outlined,
                      size: 30,
                    ),

                    // Teksten på knappen.
                    label: const Text(
                      'Se varer',
                      style: TextStyle(fontSize: 22),
                    ),
                  ),
                ),


                // Afstand mellem Se varer og vores testknap.
                const SizedBox(height: 30),

// Midlertidig test af forbindelsen til CarPartsAPI.
                ElevatedButton(
                  onPressed: () async {

                    try {

                      // Opretter en instans af vores API-service.
                      final apiService = ApiService();

                      // Sender en POST-request til API'et.
                      final result = await apiService.testConnection();

                      // Udskriver svaret fra API'et i konsollen.
                      debugPrint(result);

                    } catch (e) {

                      // Udskriver eventuelle fejl i konsollen.
                      debugPrint('API fejl: $e');
                    }
                  },
                  child: const Text('Test API forbindelse'),
                ),
              ],
              
            ),
          ),
        ),
      ),
    );
  }
}