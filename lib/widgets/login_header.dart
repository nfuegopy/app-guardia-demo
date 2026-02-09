import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      duration: const Duration(milliseconds: 800),
      child: Column(
        children: [
          const Icon(
            Icons.shield_moon_rounded,
            size: 80,
            color: Color(0xFF0F172A),
          ),
          const SizedBox(height: 20),
          const Text(
            'GPS Guardias',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Inicia sesión para comenzar tu turno',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
