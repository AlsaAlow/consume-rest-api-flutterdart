import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:consume_rest_api/models/user.dart';

class ApiService {
  static Future<List<User>> fetchUsers() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/users');

    final response = await http.get(
      url,
      headers: {
        "User-Agent": "Mozilla/5.0",
        "Accept": "application/json",
      },
    );

    print("Status: ${response.statusCode}");
    print("Body: ${response.body}");

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception('Failed: ${response.statusCode}');
    }
  }
}