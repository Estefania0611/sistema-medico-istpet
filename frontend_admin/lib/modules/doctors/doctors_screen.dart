import 'package:flutter/material.dart' hide SearchBar;
import 'package:provider/provider.dart';
import '../../shared/models/user.dart';
import '../../shared/services/user_service.dart';
import '../../shared/widgets/search_bar.dart';
import '../../shared/widgets/user_tile.dart';
import 'doctor_detail_screen.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userService = Provider.of<UserService>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SearchBar(
            onChanged: (value) => userService.searchDoctors(value),
            hintText: 'Buscar médicos...',
          ),
        ),
        Expanded(
          child: StreamBuilder<List<User>>(
            stream: userService.doctorsStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final doctors = snapshot.data ?? [];

              return ListView.builder(
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  final doctor = doctors[index];
                  return UserTile(
                    user: doctor,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DoctorDetailScreen(doctor: doctor),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () {
              // Agregar nuevo médico
            },
            child: const Text('Agregar Médico'),
          ),
        ),
      ],
    );
  }
}