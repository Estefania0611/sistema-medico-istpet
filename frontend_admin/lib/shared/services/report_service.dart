import 'dart:async';
import 'package:flutter/material.dart';
import '../models/report_data.dart';
import 'api_service.dart';

class ReportService with ChangeNotifier {
  final ApiService _api = ApiService();
  final StreamController<ReportData> _reportStream =
      StreamController<ReportData>.broadcast();

  Stream<ReportData> get reportStream => _reportStream.stream;

  Future<void> loadReportData(DateTimeRange dateRange) async {
    try {
      final response = await _api.get(
        '/api/admin/reportes/estudiantes-atendidos',
        params: {
          'fecha_inicio': _formatDate(dateRange.start),
          'fecha_fin': _formatDate(dateRange.end),
        },
      );

      final reportData = ReportData.fromJson(response.data);
      _reportStream.add(reportData);
    } catch (e) {
      debugPrint('Error loading report data: $e');
      _reportStream.addError(e);
    }
  }

  Future<Map<String, dynamic>> getStatistics() async {
    try {
      final response = await _api.get('/api/admin/estadisticas');
      return response.data;
    } catch (e) {
      debugPrint('Error getting statistics: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getAppointmentsByMonth() async {
    try {
      final response = await _api.get('/api/admin/estadisticas');
      return response.data['citas_por_mes'];
    } catch (e) {
      debugPrint('Error getting appointments by month: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> getTopDiagnoses() async {
    try {
      final response = await _api.get('/api/admin/estadisticas');
      return response.data['diagnosticos_frecuentes'];
    } catch (e) {
      debugPrint('Error getting top diagnoses: $e');
      rethrow;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _reportStream.close();
    super.dispose();
  }
}
