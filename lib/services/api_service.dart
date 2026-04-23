import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class ApiService {
  static const String _baseUrl = "https://rickandmortyapi.com/api/character";

  Future<List<Character>> fetchCharacters(String name) async {
    String url = _baseUrl;
    if (name.isNotEmpty) {
      url += "?name=$name";
    }

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['results'] as List)
          .map((item) => Character.fromJson(item))
          .toList();
    } else {
      throw Exception("Personagem não encontrado.");
    }
  }
}
