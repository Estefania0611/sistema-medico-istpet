class ReportData {
  final int totalConsultations;
  final int uniqueStudents;
  final int activeDoctors;
  final List<MonthlyData> monthlyData;
  final List<DiagnosisData> topDiagnoses;

  ReportData({
    required this.totalConsultations,
    required this.uniqueStudents,
    required this.activeDoctors,
    required this.monthlyData,
    required this.topDiagnoses,
  });

  factory ReportData.fromJson(Map<String, dynamic> json) {
    return ReportData(
      totalConsultations: json['resumen']['total_consultas'] ?? 0,
      uniqueStudents: json['resumen']['estudiantes_unicos'] ?? 0,
      activeDoctors: json['resumen']['medicos_activos'] ?? 0,
      monthlyData: (json['citas_por_mes'] as List<dynamic>?)
          ?.map((item) => MonthlyData.fromJson(item))
          .toList() ?? [],
      topDiagnoses: (json['diagnosticos_frecuentes'] as List<dynamic>?)
          ?.map((item) => DiagnosisData.fromJson(item))
          .toList() ?? [],
    );
  }

  factory ReportData.empty() {
    return ReportData(
      totalConsultations: 0,
      uniqueStudents: 0,
      activeDoctors: 0,
      monthlyData: [],
      topDiagnoses: [],
    );
  }
}

class MonthlyData {
  final String month;
  final int totalAppointments;
  final int completedAppointments;

  MonthlyData({
    required this.month,
    required this.totalAppointments,
    required this.completedAppointments,
  });

  factory MonthlyData.fromJson(Map<String, dynamic> json) {
    return MonthlyData(
      month: json['mes'] ?? '',
      totalAppointments: json['total_citas'] ?? 0,
      completedAppointments: json['citas_completadas'] ?? 0,
    );
  }
}

class DiagnosisData {
  final String diagnosis;
  final int count;

  DiagnosisData({
    required this.diagnosis,
    required this.count,
  });

  factory DiagnosisData.fromJson(Map<String, dynamic> json) {
    return DiagnosisData(
      diagnosis: json['diagnostico'] ?? '',
      count: json['cantidad'] ?? 0,
    );
  }
}