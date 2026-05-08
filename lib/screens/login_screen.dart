import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final authService = AuthService();

    return Scaffold(

      body: Center(

        child: ElevatedButton(

          onPressed: () async {

            final user = await authService.signInWithGoogle();

            if (user != null) {

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const HomeScreen(),
                ),
              );
            }
          },

          child: const Text(
            'Iniciar sesión con Google',
          ),
        ),
      ),
    );
  }
}