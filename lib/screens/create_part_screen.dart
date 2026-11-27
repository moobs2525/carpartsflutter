import 'package:flutter/material.dart';
import '../widgets/carparts_appbar.dart';

// dd
// CreatePartScreen er skærmen, hvor brugeren kan oprette en reservedel.
class CreatePartScreen extends StatefulWidget {

  // Gemmer brugernavnet på den bruger, der er logget ind.
  final String username;

  // Constructor til CreatePartScreen.
  // required betyder, at vi skal sende et username med.
  const CreatePartScreen({
    super.key,
    required this.username,
  });

  // Opretter den State-klasse, som styrer sidens tilstand.
  @override
  State<CreatePartScreen> createState() => _CreatePartScreenState();
}


// Denne klasse indeholder sidens tilstand og funktionalitet.
// _ betyder det kun kan bruges i denne dart fil
class _CreatePartScreenState extends State<CreatePartScreen> {


  // CONTROLLERS TIL TEKSTFELTER
  final TextEditingController vinController = TextEditingController();

  final TextEditingController titleController = TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  final TextEditingController priceController = TextEditingController();


  // Gemmer den valgte stand på reservedelen.
  // String? betyder, at variablen gerne må være null.
  String? selectedCondition;


  // Liste over de muligheder, brugeren kan vælge
  final List<String> conditions = [
    'Som ny',
    'God stand',
    'Renoveret',
  ];


  // dispose() kaldes, når denne State fjernes permanent, og dermed frigive vores controllers
  @override
  void dispose() {

    vinController.dispose();
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();

    super.dispose();
  }


  // build() opbygger det visuelle indhold på skærmen.
  @override
  Widget build(BuildContext context) {

    // Scaffold danner grundstrukturen for siden.
    return Scaffold(

      // Sætter baggrundsfarven til hvid.
      backgroundColor: Colors.white,


      // Her indsætter vi vores egen CarPartsAppBar.
      appBar: CarPartsAppBar(
        username: widget.username,
        showBackButton: true,
      ),


      // BODY - sidens hovedindhold
      // SingleChildScrollView gør det muligt at scrolle op og ned på siden.
      body: SingleChildScrollView(

        // Center placerer indholdet i midten vandret.
        child: Center(

          child: ConstrainedBox(

            // Begrænser formularens bredde til 500 pixels.
            constraints: const BoxConstraints(maxWidth: 500),

            child: Padding(

              // Laver 20 pixels afstand omkring formularen.
              padding: const EdgeInsets.all(20),
              
              // Column placerer elementerne lodret.
              child: Column(

               
                
                // CrossAxisAlignment.start betyder, at elementerne placeres mod venstre.
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [


                  // overskriften på siden
                  const Text(
                    'Opret ny reservedel',

                    // Bestemmer tekstens størrelse og tykkelse.
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  // Laver 25 pixels afstand til næste element.
                  const SizedBox(height: 25),
                  
                  // Row placerer elementerne vandret.
                  Row(
                    children: [

                      // Expanded får tekstfeltet til at fylde, den ledige plads i vores Row.
                      Expanded(

                        child: TextField(

                          // Forbinder tekstfeltet med vinController.
                          controller: vinController,

                          // InputDecoration bestemmer, hvordan tekstfeltet ser ud.
                          decoration: const InputDecoration(

                            // tekst, der vises, indtil der bliver skrevet
                            hintText: 'Indtast stelnummer',

                            // Laver en synlig ramme omkring feltet.
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),


                      // Afstand mellem tekstfeltet og kameraikonet.
                      const SizedBox(width: 10),


                      // Kamera- knap
                      IconButton(

                        // onPressed bestemmer, hvad der sker,når brugeren trykker på kameraikonet.
                        // vi skal måske have lavet den til at vi skal tage billede, snakker vi om senere
                        onPressed: () {
                        },

                        // Kameraikonet.
                        icon: const Icon(
                          Icons.camera_alt,
                          size: 30,
                        ),
                      ),
                    ],
                  ),

                  // Afstand mellem tekstfelter 
                  const SizedBox(height: 10),

                  
                  // Den røde tekst under, som siger om vi har fundet bil eller ej
                  const Text(
                    'Bilmodel: Ikke fundet',

                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                    ),
                  ),
                  
                  //afstand
                  const SizedBox(height: 25),
                  
                  //overskriften på reservedel
                  TextField(

                    // Controlleren gemmer den tekst
                    controller: titleController,

                    decoration: const InputDecoration(

                      // labelText viser feltets navn.
                      // Teksten flytter sig op, når feltet aktiveres.
                      labelText: 'Overskrift',

                      border: OutlineInputBorder(),
                    ),
                  ),


                  //afstand
                  const SizedBox(height: 20),

                  // OutlinedButton.icon opretter en knap
                  OutlinedButton.icon(

                    onPressed: () {

                      // Billedupload har vi ikke lavet endnu, så der kommer en besked
                      ScaffoldMessenger.of(context).showSnackBar(

                        const SnackBar(
                          content: Text(
                            'Billedupload tilføjes senere',
                          ),
                        ),
                      );
                    },

                    // Ikon, der viser et kamera med et plus.
                    icon: const Icon(Icons.add_a_photo),
                    
                    //teksten på kanppen
                    label: const Text('Tilføj billede'),
                  ),

                  //afstand
                  const SizedBox(height: 20),
                  
                  // DropdownButtonFormField opretter en menu, med varens stand
                  DropdownButtonFormField<String>(

                    // Viser den valgte værdi, den starter som null
                    initialValue: selectedCondition,
                    
                    //teksten varens stand bliver flyttet op når man aktivere dropdown
                    decoration: const InputDecoration(
                      labelText: 'Varens stand',
                      border: OutlineInputBorder(),
                    ),


                    // items bestemmer, hvilke valgmuligheder, der skal vises i dropdown-menuen.
                    items: conditions.map((condition) {

                      return DropdownMenuItem(

                        // Den værdi, som gemmes ved valg.
                        value: condition,

                        // Den tekst, som vi ser.
                        child: Text(condition),
                      );

                    }).toList(),


                    // onChanged bliver kaldt, når brugeren vælger en ny stand.
                    onChanged: (value) {

                      // setState fortæller Flutter, at sidens tilstand har ændret sig.
                      setState(() {

                        // Gemmer brugerens valg.
                        selectedCondition = value;
                      });
                    },
                  ),

                  //afstand
                  const SizedBox(height: 20),

                  
                  TextField(

                    // Controller til den indtastede pris.
                    controller: priceController,

                    // Viser et tastatur, der er beregnet, til indtastning af tal og decimaltal.
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),

                   //viser pris i feltet og placere det højere op når vi aktiverer feltet
                    decoration: const InputDecoration(

                      labelText: 'Pris',
                      
                      border: OutlineInputBorder(),
                    ),
                  ),

                  //afstand
                  const SizedBox(height: 30),
                  
                  //opret vare
                  SizedBox(

                    // Knappen fylder den tilgængelige bredde.
                    width: double.infinity,

                    // Knappen får en højde på 55 pixels.
                    height: 55,

                    child: ElevatedButton.icon(

                      // onPressed bliver kaldt, når brugeren trykker på Opret vare.
                      onPressed: () {

                        // her skal vi lave funktion til at indsætte data i db

                        // viser en besked
                        ScaffoldMessenger.of(context).showSnackBar(

                          const SnackBar(
                            content: Text(
                              'Varen skal i db',
                            ),
                          ),
                        );
                      },

                      // Ikon med et flueben.
                      icon: const Icon(Icons.check_circle),

                      // Teksten på knappen.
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