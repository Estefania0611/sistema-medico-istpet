import 'package:flutter/material.dart';
import '../models/user.dart';

class UserTile extends StatelessWidget {
  final User user;
  final VoidCallback onTap;

  const UserTile({
    super.key,
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _getUserColor(user.userType),
        child: Text(
          user.firstName[0] + user.lastName[0],
          style: const TextStyle(color: Colors.white),
        ),
      ),
      title: Text('${user.firstName} ${user.lastName}'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(user.email),
          Text(
            _getUserTypeText(user.userType),
            style: TextStyle(
              color: _getUserTypeColor(user.userType),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      trailing: Icon(
        user.isActive ? Icons.check_circle : Icons.remove_circle,
        color: user.isActive ? Colors.green : Colors.red,
      ),
      onTap: onTap,
    );
  }

  Color _getUserColor(String userType) {
    switch (userType) {
      case 'administrador':
        return Colors.red;
      case 'medico':
        return Colors.blue;
      case 'estudiante':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getUserTypeText(String userType) {
    switch (userType) {
      case 'administrador':
        return 'Administrador';
      case 'medico':
        return 'Médico';
      case 'estudiante':
        return 'Estudiante';
      default:
        return userType;
    }
  }

  Color _getUserTypeColor(String userType) {
    switch (userType) {
      case 'administrador':
        return Colors.red;
      case 'medico':
        return Colors.blue;
      case 'estudiante':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}