import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../models/turno.dart';
import '../services/api_service.dart';

class SocketProvider with ChangeNotifier {
  late IO.Socket socket;
  List<Turno> turnos = [];

  void initSocket() {
    socket = IO.io('http://10.0.2.2:3000', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });

    socket.onConnect((_) async {
      print("Administrador conectado al socket");
      await cargarTurnos();
    });

    socket.on('nuevo_turno', (_) => cargarTurnos());
    socket.on('turno_actualizado', (_) => cargarTurnos());
  }

  Future<void> cargarTurnos() async {
    turnos = await ApiService.obtenerTurnos();
    notifyListeners();
  }

  Future<void> cambiarEstado(int id, String nuevoEstado) async {
    await ApiService.actualizarEstado(id, nuevoEstado);
    await cargarTurnos();
  }
}
