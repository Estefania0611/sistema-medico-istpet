class Appointment {
  final int id;
  final int studentId;
  final String studentName;
  final int? doctorId;
  final String? doctorName;
  final String date;
  final String time;
  final String? reason;
  final String status;
  final String? diagnosis;
  final String? medications;
  final String? instructions;

  Appointment({
    required this.id,
    required this.studentId,
    required this.studentName,
    this.doctorId,
    this.doctorName,
    required this.date,
    required this.time,
    this.reason,
    required this.status,
    this.diagnosis,
    this.medications,
    this.instructions,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      studentId: json['estudiante_id'],
      studentName: '${json['estudiante_nombres']} ${json['estudiante_apellidos']}',
      doctorId: json['medico_id'],
      doctorName: json['medico_nombres'] != null 
          ? '${json['medico_nombres']} ${json['medico_apellidos']}' 
          : null,
      date: json['fecha_cita'],
      time: json['hora_cita'],
      reason: json['motivo_consulta'],
      status: json['estado'],
      diagnosis: json['diagnostico'],
      medications: json['medicamentos_recetados'],
      instructions: json['indicaciones'],
    );
  }
}