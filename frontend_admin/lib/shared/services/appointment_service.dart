import 'package:flutter/material.dart';
import '../models/appointment.dart';
import 'api_service.dart';

class AppointmentService with ChangeNotifier {
  final ApiService _api = ApiService();
  List<Appointment> _appointments = [];
  List<Appointment> _recentAppointments = [];

  List<Appointment> get appointments => _appointments;
  List<Appointment> get recentAppointments => _recentAppointments;
  int get scheduledAppointments => _appointments.where((a) => a.status == 'programada').length;
  int get completedAppointments => _appointments.where((a) => a.status == 'completada').length;

  Future<void> loadAppointments() async {
    try {
      final response = await _api.get('/admin/citas');
      final List<dynamic> data = response.data;
      
      _appointments = data.map((json) => Appointment.fromJson(json)).toList();
      _recentAppointments = _appointments.take(10).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading appointments: $e');
      rethrow;
    }
  }

  Future<List<Appointment>> getAppointments({
    String searchQuery = '',
    String status = 'all',
    DateTime? date,
  }) async {
    if (_appointments.isEmpty) {
      await loadAppointments();
    }

    List<Appointment> filtered = _appointments;

    // Filtrar por estado
    if (status != 'all') {
      filtered = filtered.where((appointment) => appointment.status == status).toList();
    }

    // Filtrar por fecha
    if (date != null) {
      filtered = filtered.where((appointment) {
        final appointmentDate = DateTime.parse(appointment.date.split('T')[0]);
        return appointmentDate.year == date.year &&
               appointmentDate.month == date.month &&
               appointmentDate.day == date.day;
      }).toList();
    }

    // Filtrar por búsqueda
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((appointment) =>
        appointment.studentName.toLowerCase().contains(query) ||
        (appointment.doctorName?.toLowerCase().contains(query) ?? false) ||
        (appointment.reason?.toLowerCase().contains(query) ?? false) ||
        (appointment.diagnosis?.toLowerCase().contains(query) ?? false)
      ).toList();
    }

    return filtered;
  }

  Future<List<String>> getAvailableTimes(String date) async {
    try {
      final response = await _api.get('/api/citas/horarios-disponibles/$date');
      return List<String>.from(response.data);
    } catch (e) {
      debugPrint('Error getting available times: $e');
      rethrow;
    }
  }

  Future<Appointment> createAppointment(Map<String, dynamic> appointmentData) async {
    try {
      final response = await _api.post('/api/citas', appointmentData);
      final newAppointment = Appointment.fromJson(response.data['cita']);
      
      _appointments.add(newAppointment);
      notifyListeners();
      
      return newAppointment;
    } catch (e) {
      debugPrint('Error creating appointment: $e');
      rethrow;
    }
  }

  Future<Appointment> assignDoctor(int appointmentId, int doctorId) async {
    try {
      final response = await _api.put('/api/admin/citas/$appointmentId/asignar-medico', {
        'medico_id': doctorId
      });
      final updatedAppointment = Appointment.fromJson(response.data['cita']);
      
      final index = _appointments.indexWhere((a) => a.id == appointmentId);
      if (index != -1) {
        _appointments[index] = updatedAppointment;
        notifyListeners();
      }
      
      return updatedAppointment;
    } catch (e) {
      debugPrint('Error assigning doctor: $e');
      rethrow;
    }
  }

  Future<Appointment> completeAppointment(int appointmentId, Map<String, dynamic> consultationData) async {
    try {
      final response = await _api.post('/api/admin/citas/$appointmentId/atender', consultationData);
      final updatedAppointment = Appointment.fromJson(response.data);
      
      final index = _appointments.indexWhere((a) => a.id == appointmentId);
      if (index != -1) {
        _appointments[index] = updatedAppointment;
        notifyListeners();
      }
      
      return updatedAppointment;
    } catch (e) {
      debugPrint('Error completing appointment: $e');
      rethrow;
    }
  }

  Future<Appointment> cancelAppointment(int appointmentId) async {
    try {
      final response = await _api.put('/api/citas/$appointmentId/cancelar', {});
      final updatedAppointment = Appointment.fromJson(response.data['cita']);
      
      final index = _appointments.indexWhere((a) => a.id == appointmentId);
      if (index != -1) {
        _appointments[index] = updatedAppointment;
        notifyListeners();
      }
      
      return updatedAppointment;
    } catch (e) {
      debugPrint('Error canceling appointment: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getAppointmentDetails(int appointmentId) async {
    try {
      final response = await _api.get('/api/admin/citas/$appointmentId/detalle');
      return response.data;
    } catch (e) {
      debugPrint('Error getting appointment details: $e');
      rethrow;
    }
  }
}