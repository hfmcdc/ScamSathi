import 'dart:convert';

import 'package:http/http.dart' as http;

/// Change at build time: --dart-define=API_URL=https://your-backend
const apiUrl = String.fromEnvironment('API_URL',
    defaultValue: 'https://scamsanthi.vercel.app');

class AnalysisResult {
  AnalysisResult.fromJson(Map<String, dynamic> json)
      : level = json['level'] as String,
        reasons = [
          for (final r in json['reasons'] as List) r['explanation'] as String
        ],
        nextSteps = List<String>.from(json['next_steps'] as List),
        note = json['note'] as String;

  final String level;
  final List<String> reasons;
  final List<String> nextSteps;
  final String note;
}

class ApiClient {
  ApiClient([http.Client? client]) : _client = client ?? http.Client();

  final http.Client _client;

  Future<AnalysisResult> analyseMessage(String text) async {
    final response = await _client
        .post(
          Uri.parse('$apiUrl/analyse/message'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'text': text}),
        )
        .timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('Server error ${response.statusCode}');
    }
    return AnalysisResult.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>);
  }
}
