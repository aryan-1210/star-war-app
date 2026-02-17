import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://swapi.dev/api';

  static Future<Map<String, dynamic>> getCharacters({required int page}) async {
    final uri = Uri.parse('$_baseUrl/people/?page=$page');

    final response = await http.get(uri, headers: {
      'Content-Type': 'application/json',
    });

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('API Error: ${response.statusCode} - ${response.reasonPhrase}');
    }
  }
}