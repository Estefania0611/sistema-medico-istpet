import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/turno.dart';

const String baseUrl = 'http://127.0.0.1:3000'; // usa tu IP o ngrok si es real

class ApiService {
  static Future<Turno> crearTurno(String nombre, String cedula) async {
    final res = await http.post(
      Uri.parse('$baseUrl/turnos'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'nombre': nombre, 'cedula': cedula}),
    );
    if (res.statusCode == 201) {
      return Turno.fromJson(jsonDecode(res.body));
    } else {
      throw Exception('Error al crear turno');
    }
  }

  static Future<Turno> buscarTurnoPorQR(String codigo) async {
    final res = await http.get(Uri.parse('$baseUrl/turnos/qr/$codigo'));
    if (res.statusCode == 200) {
      return Turno.fromJson(jsonDecode(res.body));
    } else {
      throw Exception('Turno no encontrado');
    }
  }
}
