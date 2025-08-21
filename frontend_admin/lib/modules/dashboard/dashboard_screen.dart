import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../shared/services/appointment_service.dart';
import '../../shared/services/user_service.dart';
import '../../shared/widgets/stats_card.dart';
import '../appointments/appointments_screen.dart';
import '../doctors/doctors_screen.dart';
import '../profile/profile_screen.dart';
import '../reports/reports_screen.dart';
import '../users/users_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardHome(),
    const AppointmentsScreen(),
    const DoctorsScreen(),
    const UsersScreen(),
    const ReportsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Cargar datos iniciales
    Provider.of<AppointmentService>(context, listen: false).loadAppointments();
    Provider.of<UserService>(context, listen: false).loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Administración'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Citas'),
          BottomNavigationBarItem(icon: Icon(Icons.medical_services), label: 'Médicos'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Usuarios'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Reportes'),
        ],
      ),
    );
  }
}

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    final appointmentService = Provider.of<AppointmentService>(context);
    final userService = Provider.of<UserService>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text(
            'Resumen del Sistema',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.5,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              StatsCard(
                title: 'Total Estudiantes',
                value: userService.totalStudents.toString(),
                icon: Icons.people,
                color: Colors.blue,
              ),
              StatsCard(
                title: 'Citas Programadas',
                value: appointmentService.scheduledAppointments.toString(),
                icon: Icons.calendar_today,
                color: Colors.orange,
              ),
              StatsCard(
                title: 'Citas Completadas',
                value: appointmentService.completedAppointments.toString(),
                icon: Icons.check_circle,
                color: Colors.green,
              ),
              StatsCard(
                title: 'Total Médicos',
                value: userService.totalDoctors.toString(),
                icon: Icons.medical_services,
                color: Colors.purple,
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Citas Recientes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...appointmentService.recentAppointments.take(5).map((appointment) {
            return ListTile(
              title: Text('${appointment.studentName} - ${appointment.date}'),
              subtitle: Text(appointment.status),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                // Navegar a detalles de cita
              },
            );
          }).toList(),
        ],
      ),
    );
  }
}