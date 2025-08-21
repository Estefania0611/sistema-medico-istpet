import 'package:flutter/material.dart';
import '../../shared/models/user.dart';
import '../../shared/widgets/detail_card.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;
  
  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${user.firstName} ${user.lastName}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DetailCard(
              title: 'Información Personal',
              items: {
                'Nombre': '${user.firstName} ${user.lastName}',
                'Correo': user.email,
                'Teléfono': user.phone ?? 'No registrado',
                'Cédula': user.idNumber,
                'Tipo de Usuario': user.userType,
                'Fecha de Registro': user.registrationDate,
              },
            ),
            const SizedBox(height: 20),
            DetailCard(
              title: 'Acciones',
              items: {},
              customWidget: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Editar usuario
                    },
                    child: const Text('Editar'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Cambiar estado
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: user.isActive ? Colors.red : Colors.green,
                    ),
                    child: Text(user.isActive ? 'Desactivar' : 'Activar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}