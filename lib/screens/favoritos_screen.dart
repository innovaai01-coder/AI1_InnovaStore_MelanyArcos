
import 'package:flutter/material.dart';
import '../models/curso.dart';
import 'detalle_screen.dart';

class FavoritosScreen extends StatelessWidget {
  final List<Curso> favoritos;

  const FavoritosScreen({
    super.key,
    required this.favoritos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis favoritos'),
        backgroundColor: const Color(0xFF003B73),
        foregroundColor: Colors.white,
      ),
      body: favoritos.isEmpty
          ? const Center(
              child: Text('Todavía no tienes cursos favoritos'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoritos.length,
              itemBuilder: (context, index) {
                final curso = favoritos[index];

                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                    title: Text(curso.nombre),
                    subtitle: Text(curso.categoria),
                    trailing: Text(
                      '\$${curso.precio.toStringAsFixed(2)}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetalleScreen(curso: curso),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
