import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    try {
      // ENTERPRISE TOUCH: Added a 10-second Timeout.
      // Agar server 10 sec me response na de, toh app freeze nahi hogi, TimeoutException throw karegi.
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw Exception(
          'Server rejected request (Error ${response.statusCode})',
        );
      }
    } on TimeoutException {
      throw Exception('Request timed out. Your internet seems unstable.');
    } catch (e) {
      throw Exception('Failed to connect. Please check your Wi-Fi/Data.');
    }
  }
}
