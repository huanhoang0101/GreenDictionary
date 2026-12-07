
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/config/api_config.dart';

class TranslationService {
  static String get _baseUrl => ApiConfig.baseUrl;

  static Future<Map<String, dynamic>> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    final uri = Uri.parse('$_baseUrl/api/translate');

    final response = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'text': text,
        'sourceLang': sourceLang,
        'targetLang': targetLang,
      }),
    );

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    );

    if (response.statusCode != 200) {
      throw Exception(
        data['error'] ?? 'Không thể dịch văn bản.',
      );
    }

    return Map<String, dynamic>.from(data);
  }

  static Future<String> getRomaji(String text) async {
    final uri = Uri.parse('$_baseUrl/api/romaji');

    final response = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode({
        'text': text,
      }),
    );

    final data = jsonDecode(
      utf8.decode(response.bodyBytes),
    );

    if (response.statusCode != 200) {
      throw Exception(
        data['error'] ?? 'Không thể chuyển sang Romaji.',
      );
    }

    return data['romaji'] as String;
  }
}
