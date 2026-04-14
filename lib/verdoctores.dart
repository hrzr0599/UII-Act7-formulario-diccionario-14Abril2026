import 'package:flutter/material.dart';
import 'diccionariodoctor.dart';

class VerDoctoresScreen extends StatefulWidget {
  const VerDoctoresScreen({super.key});

  @override
  State<VerDoctoresScreen> createState() => _VerDoctoresScreenState();
}

class _VerDoctoresScreenState extends State<VerDoctoresScreen> {
  @override
  Widget build(BuildContext context) {
    // Obtener los doctores de manera reactiva para reconstruir si hay cambios
    final doctores = datosempleado.values.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Color gris muy claro
      appBar: AppBar(
        title: const Text('Lista de Doctores'),
        backgroundColor: const Color(0xFF003366),
        foregroundColor: Colors.white,
      ),
      body: doctores.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text(
                    'No hay doctores registrados',
                    style: TextStyle(fontSize: 20, color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: doctores.length,
              itemBuilder: (context, index) {
                final doctor = doctores[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.white,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF003366),
                      radius: 25,
                      child: Text(
                        doctor.id.toString(),
                        style: const TextStyle(
                          color: Colors.white, 
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    title: Text(
                      doctor.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF003366),
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.medical_services, size: 18, color: Color(0xFFD32F2F)),
                              const SizedBox(width: 8),
                              Text(
                                doctor.especialidad,
                                style: TextStyle(fontSize: 15, color: Colors.grey.shade800),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.attach_money, size: 18, color: Colors.green),
                              const SizedBox(width: 8),
                              Text(
                                doctor.salario.toStringAsFixed(2),
                                style: const TextStyle(
                                  fontSize: 15, 
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
