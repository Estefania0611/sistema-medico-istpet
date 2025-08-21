import 'package:flutter/material.dart';
import 'package:cliente_turnos/screens/crear_turno_screen.dart';
import 'package:cliente_turnos/screens/escaneo_qr_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Turnos Cliente',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Turnos - Cliente')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Registrar Turno"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CrearTurnoScreen()),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Escanear QR"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EscaneoQRScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
