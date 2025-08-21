import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../shared/models/report_data.dart';
import '../../shared/services/report_service.dart';
import '../../shared/widgets/date_range_picker.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  DateTimeRange? _dateRange;

  @override
  Widget build(BuildContext context) {
    final reportService = Provider.of<ReportService>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          DateRangePicker(
            onRangeSelected: (range) {
              setState(() => _dateRange = range);
              reportService.loadReportData(range);
            },
          ),
          if (_dateRange != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'Reporte del ${DateFormat('dd/MM/yyyy').format(_dateRange!.start)} '
                'al ${DateFormat('dd/MM/yyyy').format(_dateRange!.end)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          StreamBuilder<ReportData>(
            stream: reportService.reportStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final reportData = snapshot.data ?? ReportData.empty();

              return Column(
                children: [
                  _buildStatsRow(reportData),
                  const SizedBox(height: 20),
                  _buildAppointmentsChart(reportData),
                  const SizedBox(height: 20),
                  _buildDiagnosesChart(reportData),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(ReportData reportData) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _StatCard(
          title: 'Total Consultas',
          value: reportData.totalConsultations.toString(),
          icon: Icons.calendar_today,
        ),
        _StatCard(
          title: 'Estudientes Únicos',
          value: reportData.uniqueStudents.toString(),
          icon: Icons.people,
        ),
        _StatCard(
          title: 'Médicos Activos',
          value: reportData.activeDoctors.toString(),
          icon: Icons.medical_services,
        ),
      ],
    );
  }

  Widget _buildAppointmentsChart(ReportData reportData) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Citas por Mes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 300,
              child: SfCartesianChart(
                primaryXAxis: CategoryAxis(),
                series: <ChartSeries>[
                  ColumnSeries<MonthlyData, String>(
                    dataSource: reportData.monthlyData,
                    xValueMapper: (MonthlyData data, _) => data.month,
                    yValueMapper: (MonthlyData data, _) => data.totalAppointments,
                    name: 'Total Citas',
                    color: Colors.blue,
                  ),
                  ColumnSeries<MonthlyData, String>(
                    dataSource: reportData.monthlyData,
                    xValueMapper: (MonthlyData data, _) => data.month,
                    yValueMapper: (MonthlyData data, _) => data.completedAppointments,
                    name: 'Completadas',
                    color: Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosesChart(ReportData reportData) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Diagnósticos Frecuentes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 300,
              child: SfCartesianChart(
                primaryXAxis: CategoryAxis(),
                series: <ChartSeries>[
                  BarSeries<DiagnosisData, String>(
                    dataSource: reportData.topDiagnoses,
                    xValueMapper: (DiagnosisData data, _) => data.diagnosis,
                    yValueMapper: (DiagnosisData data, _) => data.count,
                    name: 'Frecuencia',
                    color: Colors.purple,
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

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Icon(icon, size: 30),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 12)),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}