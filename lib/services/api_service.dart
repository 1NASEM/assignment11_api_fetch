import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService {
  static const String _url = 'https://jsonplaceholder.typicode.com/users/1';

  static Future<User> fetchUser() async {
    final response = await http.get(Uri.parse(_url));
    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      return User.fromJson(json);
    } else {
      throw Exception('Failed to fetch user. Status: ${response.statusCode}');
    }
  }
}
