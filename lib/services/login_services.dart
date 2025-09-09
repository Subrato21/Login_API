import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginServices {
  static const String _baseUrl = 'https://api.wediscount.org/api/v1';

  Future<bool> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/Login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'userName': username,
        'password': password,
      }),
    );

    // print("Status Code: ${response.statusCode}");
    // print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
