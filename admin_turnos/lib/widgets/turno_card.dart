import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/turno.dart';
import '../providers/socket_provider.dart';

class TurnoCard extends StatelessWidget {
  final Turno turno;
  const TurnoCard({super.key, required this.turno});

  @override
  Widget build(BuildContext context) {
    final socket = Provider.of<SocketProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      child: ListTile(
        title: Text("${turno.nombre} (${turno.cedula})"),
        subtitle: Text("Estado: ${turno.estado}"),
        trailing: PopupMenuButton<String>(
          onSelected: (valor) => socket.cambiarEstado(turno.id, valor),
          itemBuilder: (context) => [
            const PopupMenuItem(value: "pendiente", child: Text("Pendiente")),
            const PopupMenuItem(value: "atendido", child: Text("Atendido")),
            const PopupMenuItem(value: "cancelado", child: Text("Cancelado")),
          ],
          icon: const Icon(Icons.edit),
        ),
      ),
    );
  }
}
