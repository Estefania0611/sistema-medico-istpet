import 'package:flutter/material.dart';
import '../../shared/models/appointment.dart';
import '../../shared/widgets/detail_card.dart';

class AppointmentDetailScreen extends StatelessWidget {
  final Appointment appointment;
  
  const AppointmentDetailScreen({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cita #${appointment.id}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DetailCard(
              title: 'Información de la Cita',
              items: {
                'Estudiante': appointment.studentName,
                'Fecha': appointment.date,
                'Hora': appointment.time,
                'Motivo': appointment.reason ?? 'No especificado',
                'Estado': appointment.status,
              },
            ),
            if (appointment.doctorName != null)
              DetailCard(
                title: 'Médico Asignado',
                items: {
                  'Nombre': appointment.doctorName!,
                },
              ),
            if (appointment.diagnosis != null)
              DetailCard(
                title: 'Detalles de la Consulta',
                items: {
                  'Diagnóstico': appointment.diagnosis!,
                  'Medicamentos': appointment.medications ?? 'No especificados',
                  'Indicaciones': appointment.instructions ?? 'No especificadas',
                },
              ),
            const SizedBox(height: 20),
            if (appointment.status == 'scheduled')
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Asignar médico
                    },
                    child: const Text('Asignar Médico'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Cancelar cita
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text('Cancelar Cita'),
                  ),
                ],
              ),
            if (appointment.status == 'in_progress')
              ElevatedButton(
                onPressed: () {
                  // Registrar consulta
                },
                child: const Text('Registrar Consulta'),
              ),
          ],
        ),
      ),
    );
  }
}