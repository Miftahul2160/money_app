
import 'package:http/http.dart' as http;

class HttpService {
  final String baseUrl = 'https://127.0.0.1:8000/api/';

  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.get(
      url,
      headers: {'Accept': 'application/json'},
    );
    return response;
  }
}

Future<http.Response> post(String endpoint, Map<String, dynamic> body, dynamic baseUrl) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.post(
      url,
      headers: {'Accept': 'application/json', 'Content-Type': 'application/json' },
    );
    return response;
  }