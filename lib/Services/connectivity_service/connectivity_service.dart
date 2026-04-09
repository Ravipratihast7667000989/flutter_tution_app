import 'dart:async';
import 'package:http/http.dart' as http;

class InternetService {
  static Future<bool> hasInternet() async {
    try {
      final response = await http
          .head(Uri.parse('https://clients3.google.com/generate_204'))
          .timeout(const Duration(seconds: 5));

      return response.statusCode == 204;
    } catch (_) {
      return false;
    }
  }
}
