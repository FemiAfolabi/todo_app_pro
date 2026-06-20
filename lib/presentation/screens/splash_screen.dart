// lib/presentation/screens/splash_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // On simule un temps de chargement ou d'affichage du logo (2 secondes)
    await Future.delayed(const Duration(seconds: 2));

    // Vérification de sécurité : on s'assure que l'écran existe toujours
    // avant d'essayer de naviguer (pratique obligatoire avec les appels asynchrones)
    if (!mounted) return;

    // L'action de navigation
    // Remplacement définitif de l'écran
    context.go('/todos');
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 100, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'Todo App Pro',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
