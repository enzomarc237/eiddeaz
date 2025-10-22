import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = 'http://127.0.0.1:8000'; // Assuming the server runs locally
  final String _apiKey = "your-secret-api-key"; // This should be stored securely

  Future<List<Map<String, dynamic>>> listScreenshots() async {
    final response = await http.post(
      Uri.parse('$_baseUrl/mcp/v1/tool/list_screenshots'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': _apiKey,
      },
      body: jsonEncode({
        "use_cache": False,
        "parameters": {},
      }),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(decoded['result']);
    } else {
      throw Exception('Failed to load screenshots');
    }
  }

  Future<List<Map<String, dynamic>>> listProjects() async {
    final response = await http.post(
      Uri.parse('$_baseUrl/mcp/v1/tool/list_projects'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': _apiKey,
      },
      body: jsonEncode({
        "use_cache": False,
        "parameters": {},
      }),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(decoded['result']);
    } else {
      throw Exception('Failed to load projects');
    }
  }
}
