import 'package:flutter/material.dart';
import '../widgets/login_header.dart'; // Importamos el logo
import '../widgets/login_form.dart'; // Importamos el formulario con la lógica

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // GestureDetector: Detecta toques en la parte blanca para cerrar el teclado
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              // physics: ClampingScrollPhysics(), // Descomentar si no quieres rebote
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  LoginHeader(), // 1. El Logo (Visual)
                  SizedBox(height: 48),
                  LoginForm(), // 2. Los Inputs y Botón (Lógico)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
