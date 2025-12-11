import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pizzeria/models/pizza.dart';

class PizzeriaService {

  static const String _baseUrl = 'http://10.0.2.2/api';



  static Future<List<Pizza>> fetchPizzas() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/pizzas/'));

      print('[DEBUG] Status: ${response.statusCode}');
      print('[DEBUG] Body: ${response.body}');

      if (response.statusCode == 200) {
        List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Pizza.fromJson(json)).toList();
      } else {
        throw Exception('Erreur ${response.statusCode}');
      }
    } catch (e) {
      print('[DEBUG] Erreur: $e');
      throw Exception('Impossible de charger les pizzas: $e');
    }
  }
}