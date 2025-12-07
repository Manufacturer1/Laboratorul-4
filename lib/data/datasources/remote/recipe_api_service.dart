import 'dart:convert';

import 'package:http/http.dart' as http;

class RecipeApiService {
  static const String baseUrl = 'https://test-api-jlbn.onrender.com/v2';

  final http.Client _client;

  RecipeApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Fetch home feed data
  Future<Map<String, dynamic>> getFeed() async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl/feed'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw ApiException(
          'Failed to load feed: ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      throw ApiException('Network error: $e');
    }
  }

  /// Fetch recipe details
  Future<Map<String, dynamic>> getRecipeDetails() async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl/feed/details'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw ApiException(
          'Failed to load recipe details: ${response.statusCode}',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      throw ApiException('Network error: $e');
    }
  }

  void dispose() {
    _client.close();
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException: $message';
}