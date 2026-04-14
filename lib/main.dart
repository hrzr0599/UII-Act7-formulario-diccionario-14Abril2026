import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturadoctores.dart';
import 'verdoctores.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hospital Starmedica',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Blanco/Gris muy claro
        primaryColor: const Color(0xFF003366), // Azul Marino
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003366),
          primary: const Color(0xFF003366),
          secondary: const Color(0xFFD32F2F), // Rojo acentos
          surface: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioScreen(),
        '/capturar': (context) => const CapturaDoctoresScreen(),
        '/ver': (context) => const VerDoctoresScreen(),
      },
    );
  }
}
