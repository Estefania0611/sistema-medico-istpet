import 'dart:async';
import 'package:flutter/material.dart';
import '../models/user.dart';
import 'api_service.dart';

class UserService with ChangeNotifier {
  final ApiService _api = ApiService();
  List<User> _users = [];
  List<User> _filteredUsers = [];
  final StreamController<List<User>> _doctorsStream = StreamController<List<User>>.broadcast();

  List<User> get users => _filteredUsers;
  Stream<List<User>> get doctorsStream => _doctorsStream.stream;
  int get totalStudents => _users.where((user) => user.userType == 'estudiante').length;
  int get totalDoctors => _users.where((user) => user.userType == 'medico').length;

  Future<void> loadUsers() async {
    try {
      final response = await _api.get('/admin/usuarios');
      final List<dynamic> data = response.data;
      
      _users = data.map((json) => User.fromJson(json)).toList();
      _filteredUsers = _users;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading users: $e');
      rethrow;
    }
  }

  Future<List<User>> getUsers({
    String searchQuery = '',
    String userType = 'all',
  }) async {
    if (_users.isEmpty) {
      await loadUsers();
    }

    // Filtrar por tipo de usuario
    List<User> filtered = _users;
    if (userType != 'all') {
      filtered = filtered.where((user) => user.userType == userType).toList();
    }

    // Filtrar por búsqueda
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((user) =>
        user.firstName.toLowerCase().contains(query) ||
        user.lastName.toLowerCase().contains(query) ||
        user.email.toLowerCase().contains(query) ||
        user.idNumber.toLowerCase().contains(query) ||
        user.phone!.toLowerCase().contains(query)
      ).toList();
    }

    return filtered;
  }

  Future<void> searchDoctors(String query) async {
    try {
      final doctors = await getUsers(userType: 'medico', searchQuery: query);
      _doctorsStream.add(doctors);
    } catch (e) {
      debugPrint('Error searching doctors: $e');
      _doctorsStream.addError(e);
    }
  }

  Future<User> getUserById(int id) async {
    try {
      final response = await _api.get('/admin/usuarios/$id');
      return User.fromJson(response.data);
    } catch (e) {
      debugPrint('Error getting user by id: $e');
      rethrow;
    }
  }

  Future<User> createUser(Map<String, dynamic> userData) async {
    try {
      final response = await _api.post('/admin/medicos', userData);
      final newUser = User.fromJson(response.data['medico']);
      
      _users.add(newUser);
      notifyListeners();
      
      return newUser;
    } catch (e) {
      debugPrint('Error creating user: $e');
      rethrow;
    }
  }

  Future<User> updateUser(int id, Map<String, dynamic> userData) async {
    try {
      final response = await _api.put('/admin/usuarios/$id', userData);
      final updatedUser = User.fromJson(response.data);
      
      final index = _users.indexWhere((user) => user.id == id);
      if (index != -1) {
        _users[index] = updatedUser;
        notifyListeners();
      }
      
      return updatedUser;
    } catch (e) {
      debugPrint('Error updating user: $e');
      rethrow;
    }
  }

  Future<void> toggleUserStatus(int id) async {
    try {
      final response = await _api.put('/admin/usuarios/$id/toggle-status', {});
      final updatedUser = User.fromJson(response.data['usuario']);
      
      final index = _users.indexWhere((user) => user.id == id);
      if (index != -1) {
        _users[index] = updatedUser;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error toggling user status: $e');
      rethrow;
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      await _api.delete('/admin/usuarios/$id');
      _users.removeWhere((user) => user.id == id);
      notifyListeners();
    } catch (e) {
      debugPrint('Error deleting user: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getUserMedicalHistory(int userId) async {
    try {
      final response = await _api.get('/admin/estudiante/$userId/historial');
      return response.data;
    } catch (e) {
      debugPrint('Error getting user medical history: $e');
      rethrow;
    }
  }

  @override
  void dispose() {
    _doctorsStream.close();
    super.dispose();
  }
}