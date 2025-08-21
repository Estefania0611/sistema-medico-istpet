import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/services/auth_service.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangeNotifierProvider(
        create: (_) => AuthService(),
        child: DefaultTabController(
          length: 2,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Sistema de Citas Médicas'), // Texto fijo
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'Iniciar Sesión'), // Texto fijo
                  Tab(text: 'Registrarse'),    // Texto fijo
                ],
              ),
            ),
            body: const TabBarView(
              children: [
                LoginScreen(),
                RegisterScreen(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}