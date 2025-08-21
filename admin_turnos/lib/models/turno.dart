class Turno {
  final int id;
  final String nombre;
  final String cedula;
  final String estado;
  final String codigoQr;

  Turno({
    required this.id,
    required this.nombre,
    required this.cedula,
    required this.estado,
    required this.codigoQr,
  });

  factory Turno.fromJson(Map<String, dynamic> json) {
    return Turno(
      id: json['id'],
      nombre: json['nombre_cliente'],
      cedula: json['cedula_cliente'],
      estado: json['estado'],
      codigoQr: json['codigo_qr'],
    );
  }
}
