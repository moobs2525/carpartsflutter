import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';
import '../models/LoginRequest.dart';

class ApiService {

  // for at køre projekt her nu 
  // flutter run -d chrome --web-port=52563 --web-browser-flag="--disable-web-security"
  
  // Adressen på vores CarPartsAPI.
  // Portnummeret er fra vores api projekt
  static const String baseUrl = 'http://localhost:5444';
  //static const String baseUrl = 'http://localhost:5000';

  // Tester forbindelsen til vores API.
  Future<String> testConnection(String number) async {
    

    // Opretter adressen til vores endpoint.
    final url = Uri.parse('$baseUrl/testFlutter');

    // Sender en POST-request til API'et.sd
    
    final response = await http.post(url);

    // Kontrollerer om forespørgslen lykkedes.
    if (response.statusCode == 200) {
      // Returnerer svaret fra API'et.
      return response.body;

    } else {

      // Kaster en fejl, hvis forespørgslen mislykkes.
      throw Exception(
        'Fejl ved forbindelse: ${response.statusCode}',
      );
    }
  }


  Future<bool> isCredentialsValid(LoginRequest loginRequest) async {
    // Opretter adressen til vores endpoint.
    final url = Uri.parse('$baseUrl/login');

    // Sender en POST-request til API'et.
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(loginRequest.toJson()),
    );

    // Kontrollerer om forespørgslen lykkedes.
    if (response.statusCode == 200) {
      return true;

    } else {
      // Kaster en fejl, hvis forespørgslen mislykkes.
      throw Exception('Fejl ved hentning af opslag: ${response.statusCode}',
      );
    }
  }
  // OPRETTELSE AF OPSLAG   -----------NY--------

  // Modtager et Post-objekt med oplysninger om reservedelen.
  // Future<String> betyder, at metoden returnerer en tekst,
  // når den asynkrone operation er færdig.
  Future<String> createPost(Post post) async {
    // Opretter adressen til vores nye endpoint.
    final url = Uri.parse('$baseUrl/testPost');

    // Sender en POST-request til API'et.
    final response = await http.post(
      // Adressen på vores endpoint.
      url,

      // Fortæller API'et, at vi sender data i JSON-format.
      headers: {
        'Content-Type': 'application/json',
      },

      // toJson() omdanner Post-objektet til et Map.
      // jsonEncode() omdanner derefter vores Map til JSON.
      body: jsonEncode(post.toJson()),
    );


    // Kontrollerer, om opslaget blev oprettet korrekt.
    if (response.statusCode == 200) {

      // Returnerer beskeden fra API'et.
      return response.body;

    } else {

      // Kaster en fejl med statuskode og besked fra API'et.
      throw Exception(
        'Fejl ved oprettelse af opslag: '
            '${response.statusCode} - ${response.body}',
      );
    }
  }
}
  
  
  
  
