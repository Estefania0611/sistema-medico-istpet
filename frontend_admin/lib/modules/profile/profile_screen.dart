import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../shared/services/auth_service.dart';
import '../../shared/widgets/detail_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('No se pudo cargar la información del usuario')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authService.logout(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
                child: Text(
                  user.firstName[0] + user.lastName[0],
                  style: const TextStyle(fontSize: 30, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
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
            ElevatedButton(
              onPressed: () {
                // Editar perfil
              },
              child: const Text('Editar Perfil'),
            ),
          ],
        ),
      ),
    );
  }
}