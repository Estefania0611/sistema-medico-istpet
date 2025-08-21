class User {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phone;
  final String idNumber;
  final String userType;
  final String registrationDate;
  final bool isActive;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone,
    required this.idNumber,
    required this.userType,
    required this.registrationDate,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['nombres'],
      lastName: json['apellidos'],
      email: json['correo'],
      phone: json['telefono'],
      idNumber: json['numero_cedula'],
      userType: json['tipo_usuario'],
      registrationDate: json['fecha_registro'],
      isActive: json['activo'] ?? true,
    );
  }
}