
import 'package:flutter/material.dart';
import '../models/curso.dart';

class DetalleScreen extends StatelessWidget {
  final Curso curso;

  const DetalleScreen({
    super.key,
    required this.curso,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del programa'),
        backgroundColor: const Color(0xFF003B73),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                color: const Color(0xFF003B73),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.school,
                size: 90,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Chip(label: Text(curso.categoria)),
            const SizedBox(height: 12),
            Text(
              curso.nombre,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Acerca del programa',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              curso.descripcion,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 24),
            const Text('Inversión'),
            Text(
              '\$${curso.precio.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
