import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/socket_provider.dart';
import '../widgets/turno_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final socket = Provider.of<SocketProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Administrador de Turnos')),
      body: RefreshIndicator(
        onRefresh: socket.cargarTurnos,
        child: ListView.builder(
          itemCount: socket.turnos.length,
          itemBuilder: (context, index) {
            final turno = socket.turnos[index];
            return TurnoCard(turno: turno);
          },
        ),
      ),
    );
  }
}
