import 'package:flutter/material.dart' hide SearchBar;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../shared/models/appointment.dart';
import '../../shared/services/appointment_service.dart';
import '../../shared/widgets/appointment_tile.dart';
import '../../shared/widgets/search_bar.dart';
import 'appointment_detail_screen.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  String _searchQuery = '';
  String _filterStatus = 'all';
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final appointmentService = Provider.of<AppointmentService>(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SearchBar(
            onChanged: (value) => setState(() => _searchQuery = value),
            hintText: 'Buscar citas...',
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _filterStatus,
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('Todas')),
                    DropdownMenuItem(value: 'scheduled', child: Text('Programadas')),
                    DropdownMenuItem(value: 'in_progress', child: Text('En Proceso')),
                    DropdownMenuItem(value: 'completed', child: Text('Completadas')),
                    DropdownMenuItem(value: 'canceled', child: Text('Canceladas')),
                  ],
                  onChanged: (value) => setState(() => _filterStatus = value!),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (date != null) {
                    setState(() => _selectedDate = date);
                  }
                },
              ),
              if (_selectedDate != null)
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() => _selectedDate = null),
                ),
            ],
          ),
        ),
        if (_selectedDate != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Mostrando citas para ${DateFormat('dd/MM/yyyy').format(_selectedDate!)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        Expanded(
          child: FutureBuilder<List<Appointment>>(
            future: appointmentService.getAppointments(
              searchQuery: _searchQuery,
              status: _filterStatus,
              date: _selectedDate,
            ),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final appointments = snapshot.data ?? [];

              return ListView.builder(
                itemCount: appointments.length,
                itemBuilder: (context, index) {
                  final appointment = appointments[index];
                  return AppointmentTile(
                    appointment: appointment,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AppointmentDetailScreen(appointment: appointment),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}