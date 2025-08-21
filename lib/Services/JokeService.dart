import 'dart:convert';
import 'package:http/http.dart' as http;

class JokeService {
  Future<Map<String, dynamic>> fetchJoke(String lang, String category) async {
    final url = Uri.parse(
      'https://v2.jokeapi.dev/joke/$category?lang=$lang',
    );

    final res = await http.get(url);
    if (res.statusCode == 200) {
      return json.decode(res.body);
    } else {
      throw Exception('Failed to load joke');
    }
  }
}
