import 'package:http/http.dart' as http;

class ApiService {

  // for at køre projekt her nu  dd
  // flutter run -d chrome --web-port=52563 --web-browser-flag="--disable-web-security"
  
  // Adressen på vores CarPartsAPI.
  // Portnummeret er fra vores api projekt
  static const String baseUrl = 'http://localhost:5444';

  // Tester forbindelsen til vores API.
  Future<String> testConnection() async {

    // Opretter adressen til vores endpoint.
    final url = Uri.parse('$baseUrl/test');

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
}