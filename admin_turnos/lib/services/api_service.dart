import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/turno.dart';

const String baseUrl = 'http://127.0.0.1:3000'; // Cambia si usas IP externa

class ApiService {
  static Future<List<Turno>> obtenerTurnos() async {
    final res = await http.get(Uri.parse('$baseUrl/turnos'));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((json) => Turno.fromJson(json)).toList();
    } else {
      throw Exception('Error al obtener turnos');
    }
  }

  static Future<Turno> actualizarEstado(int id, String estado) async {
    final res = await http.put(
      Uri.parse('$baseUrl/turnos/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'estado': estado}),
    );
    if (res.statusCode == 200) {
      return Turno.fromJson(jsonDecode(res.body));
    } else {
      throw Exception('Error al cambiar estado');
    }
  }
}
