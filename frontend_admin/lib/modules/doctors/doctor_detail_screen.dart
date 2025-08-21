import 'package:flutter/material.dart';
import '../../shared/models/user.dart';
import '../../shared/widgets/detail_card.dart';

class DoctorDetailScreen extends StatelessWidget {
  final User doctor;
  
  const DoctorDetailScreen({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dr. ${doctor.firstName} ${doctor.lastName}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DetailCard(
              title: 'Información Personal',
              items: {
                'Nombre': '${doctor.firstName} ${doctor.lastName}',
                'Correo': doctor.email,
                'Teléfono': doctor.phone ?? 'No registrado',
                'Cédula': doctor.idNumber,
                'Fecha de Registro': doctor.registrationDate,
              },
            ),
            const SizedBox(height: 20),
            DetailCard(
              title: 'Citas Asignadas',
              items: {}, // Aquí irían las estadísticas de citas
              customWidget: const Text('Gráfico o lista de citas próximas'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Editar médico
                  },
                  child: const Text('Editar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Desactivar médico
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text('Desactivar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}