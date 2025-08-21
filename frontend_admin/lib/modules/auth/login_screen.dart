import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/widgets/input_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../dashboard/dashboard_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: authService.loginFormKey,
        child: ListView(
          children: [
            InputField(
              label: 'Correo electrónico',
              controller: authService.emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingrese su correo';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            InputField(
              label: 'Contraseña',
              controller: authService.passwordController,
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingrese su contraseña';
                }
                return null;
              },
            ),
            const SizedBox(height: 30),
            PrimaryButton(
              text: 'Iniciar sesión',
              onPressed: () async {
                if (authService.loginFormKey.currentState!.validate()) {
                  final success = await authService.login();
                  if (success && context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DashboardScreen()),
                    );
                  }
                }
              },
              isLoading: authService.isLoading,
            ),
          ],
        ),
      ),
    );
  }
}