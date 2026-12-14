import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';
import '../models/LoginRequest.dart';

import 'package:http/browser_client.dart';

// Handles communication between the Flutter application and the API.
class ApiService {

  // Defines the API base URL with an alternative port for development.
  static const String baseUrl = 'http://localhost:5444';
  //static const String baseUrl = 'http://localhost:5000';

  // Validates user credentials through the API.
  Future<bool> isCredentialsValid(LoginRequest loginRequest) async {
    final url = Uri.parse('$baseUrl/login');
    final client = BrowserClient()..withCredentials = true;

    try {
      // Sends the login credentials as JSON.
      final response = await client.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(loginRequest.toJson()),
      );

      // Handles the login response.
      if (response.statusCode == 200) {
        return true;
      }

      if (response.statusCode == 401) {
        return false;
      }

      throw Exception(
        'Fejl ved login: ${response.statusCode} ${response.body}',
      );
    } finally {
      client.close();
    }
  }

  // Creates a new post through the API.
  Future<bool> createPost(Post post, {String? token}) async {
    print('Opretter post med token: $token');
    final url = Uri.parse('$baseUrl/createPost');
    final client = BrowserClient()..withCredentials = true;

    try {
      // Defines request headers with optional token authentication.
      final headers = <String, String>{
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      // Sends the post data as JSON.
      final response = await client.post(
        url,
        headers: headers,
        body: jsonEncode(post.toJson()),
      );

      // Handles the response from the API.
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }

      print('createPost fejlede (${response.statusCode}): ${response.body}');
      return false;
    } finally {
      client.close();
    }
  }

  // Sends a logout request to the API.
  Future<bool> logout() async {
    final url = Uri.parse('$baseUrl/logout');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}