import 'package:flutter/material.dart';
import '../models/appointment.dart';

class AppointmentTile extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback onTap;

  const AppointmentTile({
    super.key,
    required this.appointment,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: _getStatusIcon(appointment.status),
        title: Text(appointment.studentName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${appointment.date} ${appointment.time}'),
            if (appointment.doctorName != null)
              Text('Médico: ${appointment.doctorName}'),
            Text(
              _getStatusText(appointment.status),
              style: TextStyle(
                color: _getStatusColor(appointment.status),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
      ),
    );
  }

  Widget _getStatusIcon(String status) {
    switch (status) {
      case 'programada':
        return const Icon(Icons.calendar_today, color: Colors.blue);
      case 'en_proceso':
        return const Icon(Icons.access_time, color: Colors.orange);
      case 'completada':
        return const Icon(Icons.check_circle, color: Colors.green);
      case 'cancelada':
        return const Icon(Icons.cancel, color: Colors.red);
      default:
        return const Icon(Icons.calendar_today, color: Colors.grey);
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'programada':
        return 'Programada';
      case 'en_proceso':
        return 'En Proceso';
      case 'completada':
        return 'Completada';
      case 'cancelada':
        return 'Cancelada';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'programada':
        return Colors.blue;
      case 'en_proceso':
        return Colors.orange;
      case 'completada':
        return Colors.green;
      case 'cancelada':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}