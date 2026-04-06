import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.model.dart';

class ApiService {
  static const _base = 'https://rickandmortyapi.com/api/character';

  Future<Map<String, dynamic>> fetchCharacters(int page) async {
    final uri = Uri.parse('$_base?page=$page');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Falha ao buscar personagens');
    }

    final data = jsonDecode(response.body);
    final results = (data['results'] as List)
        .map((e) => Character.fromJson(e))
        .toList();

    return {'characters': results, 'hasNextPage': data['info']['next'] != null};
  }
}
