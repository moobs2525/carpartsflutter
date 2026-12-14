import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';
import '../models/LoginRequest.dart';

import 'package:http/browser_client.dart';

class ApiService {

  static const String baseUrl = 'http://localhost:5444';
  //static const String baseUrl = 'http://localhost:5000';

  Future<bool> isCredentialsValid(LoginRequest loginRequest) async {
  final url = Uri.parse('$baseUrl/login');
  final client = BrowserClient()..withCredentials = true;

  try {
    final response = await client.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(loginRequest.toJson()),
    );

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

  // Modtager et Post-objekt med oplysninger om reservedelen.
  // Future<String> betyder, at metoden returnerer en tekst,
  // når den asynkrone operation er færdig.
  Future<bool> createPost(Post post, {String? token}) async {
    print('Opretter post med token: $token');
    final url = Uri.parse('$baseUrl/createPost');
    final client = BrowserClient()..withCredentials = true;

    try {
      final headers = <String, String>{
        'Content-Type': 'application/json',
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      };

      final response = await client.post(
        url,
        headers: headers,
        body: jsonEncode(post.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }

      print('createPost fejlede (${response.statusCode}): ${response.body}');
      return false;
    } finally {
      client.close();
    }
  }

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
