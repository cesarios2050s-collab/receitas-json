import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> getReceitas() async {

  final url = Uri.parse('https://dummyjson.com/recipes');

  try {
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      final List receitas = data['recipes'] ?? [];

      return receitas;
    } else {
      throw Exception('Erro ao buscar receitas: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Erro ao buscar receitas: $e');
  }
}