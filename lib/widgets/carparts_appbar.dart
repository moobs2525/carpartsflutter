import 'package:flutter/material.dart';


// CarPartsAppBar er vores egen topbjælke, som bruges på flere sider.
class CarPartsAppBar extends StatelessWidget
    implements PreferredSizeWidget {


  // Gemmer brugernavnet på den bruger, der er logget ind.
  final String username;


  // Bestemmer om tilbageknappen skal vises.
  final bool showBackButton;


  // Constructor til vores CarPartsAppBar.
  const CarPartsAppBar({
    super.key,
    required this.username,
    this.showBackButton = false,
  });


  // build() opbygger det visuelle indhold i vores AppBar.
  //dd
  @override
  Widget build(BuildContext context) {

    // topbjælke.
    return AppBar(

      // Sætter baggrundsfarven til en mørk blå.
      backgroundColor: Colors.blue[800],

      // Sætter standardfarven på tekst og ikoner til hvid.
      foregroundColor: Colors.white,
      
      
      // bestemmer om man kan indsætte en tilbageknap.
      automaticallyImplyLeading: showBackButton,
      

      // titlen
      title: const Text(
        'CarParts Mobile',

        // TextStyle bestemmer tekstens udseende.
        style: TextStyle(

          // Skriftstørrelsen sættes til 24.
          fontSize: 24,

          // Gør teksten fed.
          fontWeight: FontWeight.bold,
        ),
      ),


      // Hvilke funktioner der er i topbarren
      actions: [

        // Viser et ikon, der forestiller en bruger.
        const Icon(Icons.account_circle),


        // afstand mellem brugerikonet og brugernavnet.
        const SizedBox(width: 8),
        
        // Brugernavnet vises
        Text(username),


        // afstand
        const SizedBox(width: 20),


        // TextButton.icon opretter en knap med tekst og ikon til logud,
        TextButton.icon(

          // hvad der sker når trykket
          onPressed: () {


            // Navigator bruges til at skifte, mellem forskellige skærme i Flutter.
            Navigator.of(context).popUntil(

              // route.isFirst kontrollerer,om vi er nået tilbage til den første skærm (logind).
                  (route) => route.isFirst,
            );

          },

          // Viser et ikon, der symboliserer log ud.
          icon: const Icon(
            Icons.logout,

            // Sætter ikonets farve til hvid.
            color: Colors.white,
          ),


          // teksten på knappen
          label: const Text(
            'Log ud',

            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),


        // afstand mellem knappen og kant af appbar
        const SizedBox(width: 15),

      ],
    );
  }
  
  // preferredSize fortæller Flutter, hvilken størrelse vores AppBar foretrækker.
  //
  // kToolbarHeight er standardhøjde

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight);
}