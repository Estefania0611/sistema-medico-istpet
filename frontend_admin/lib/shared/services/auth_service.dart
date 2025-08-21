import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService with ChangeNotifier {
  final ApiService _api = ApiService();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  bool isLoading = false;
  User? _currentUser;

  User? get currentUser => _currentUser;

  Future<bool> login() async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _api.post('/api/auth/login', {
        'correo': emailController.text,
        'password': passwordController.text,
      });

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', response.data['token']);

      _currentUser = User.fromJson(response.data['usuario']);
      return true;
    } catch (e) {
      debugPrint('Login error: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String idNumber,
    String? phone,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _api.post('/api/auth/registro', {
        'nombres': firstName,
        'apellidos': lastName,
        'correo': email,
        'password': password,
        'telefono': phone,
        'numero_cedula': idNumber,
      });

      return {
        'message': response.data['message'],
        'usuario': response.data['usuario'],
      };
    } catch (e) {
      debugPrint('Register error: $e');
      
      if (e is DioException) {
        final errorData = e.response?.data;
        if (errorData != null && errorData['error'] != null) {
          throw Exception(errorData['error']);
        }
      }
      
      throw Exception('Error en el registro. Por favor intente nuevamente.');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    _currentUser = null;
    emailController.clear();
    passwordController.clear();
    ApiService.navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (route) => false);
  }

  Future<bool> checkAuth() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    
    if (token == null) return false;

    try {
      final response = await _api.get('/usuario/perfil');
      _currentUser = User.fromJson(response.data);
      return true;
    } catch (e) {
      return false;
    }
  }
}