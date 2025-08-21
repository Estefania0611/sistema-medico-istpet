import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/api_service.dart';
import '../models/turno.dart';

class CrearTurnoScreen extends StatefulWidget {
  const CrearTurnoScreen({super.key});
  @override
  State<CrearTurnoScreen> createState() => _CrearTurnoScreenState();
}

class _CrearTurnoScreenState extends State<CrearTurnoScreen> {
  final nombreController = TextEditingController();
  final cedulaController = TextEditingController();
  Turno? turno;

  Future<void> registrar() async {
    final nuevoTurno = await ApiService.crearTurno(
      nombreController.text,
      cedulaController.text,
    );
    setState(() {
      turno = nuevoTurno;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrar Turno")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(labelText: "Nombre"),
            ),
            TextField(
              controller: cedulaController,
              decoration: const InputDecoration(labelText: "Cédula"),
            ),
            ElevatedButton(
              onPressed: registrar,
              child: const Text("Obtener Turno"),
            ),
            const SizedBox(height: 20),
            if (turno != null) ...[
              Text("Código: ${turno!.codigoQr}"),
              QrImageView(data: turno!.codigoQr, size: 200),
              Text("Estado: ${turno!.estado}"),
            ],
          ],
        ),
      ),
    );
  }
}
