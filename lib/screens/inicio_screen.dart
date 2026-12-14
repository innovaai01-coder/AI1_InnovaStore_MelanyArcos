
import 'package:flutter/material.dart';
import '../models/curso.dart';
import '../services/curso_service.dart';
import '../services/favoritos_service.dart';
import 'detalle_screen.dart';
import 'favoritos_screen.dart';

class InicioScreen extends StatefulWidget {
  final VoidCallback cambiarTema;

  const InicioScreen({
    super.key,
    required this.cambiarTema,
  });

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final servicio = CursoService();
  final favoritosService = FavoritosService();

  late Future<List<Curso>> cursos;

  List<int> favoritos = [];
  String busqueda = '';
  bool guardando = false;

  @override
  void initState() {
    super.initState();
    cursos = cargarDatos();
  }

  Future<List<Curso>> cargarDatos() async {
    favoritos = await favoritosService.obtenerFavoritos();
    return servicio.obtenerCursos();
  }

  void recargar() {
    setState(() {
      cursos = cargarDatos();
    });
  }

  Future<void> cambiarFavorito(int id) async {
    if (guardando) return;

    final nuevos = List<int>.from(favoritos);

    if (nuevos.contains(id)) {
      nuevos.remove(id);
    } else {
      nuevos.add(id);
    }

    setState(() {
      guardando = true;
    });

    try {
      await favoritosService.guardarFavoritos(nuevos);

      if (!mounted) return;

      setState(() {
        favoritos = nuevos;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo guardar el favorito'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          guardando = false;
        });
      }
    }
  }

  String? validarBusqueda(String valor) {
    final texto = valor.trim();

    if (texto.isNotEmpty && texto.length < 2) {
      return 'Escribe al menos 2 caracteres';
    }

    if (texto.length > 50) {
      return 'Máximo 50 caracteres';
    }

    return null;
  }

  IconData iconoCurso(int id) {
    switch (id) {
      case 1:
        return Icons.flight_takeoff;
      case 2:
        return Icons.home_work;
      case 3:
        return Icons.school;
      case 4:
        return Icons.event;
      default:
        return Icons.menu_book;
    }
  }

  @override
  Widget build(BuildContext context) {
    final oscuro =
        Theme.of(context).brightness == Brightness.dark;

    return FutureBuilder<List<Curso>>(
      future: cursos,
      builder: (context, snapshot) {
        final todos = snapshot.data ?? <Curso>[];
        final errorBusqueda = validarBusqueda(busqueda);

        final lista = todos.where((curso) {
          if (errorBusqueda != null) return true;

          final texto = busqueda.trim().toLowerCase();

          return curso.nombre.toLowerCase().contains(texto) ||
              curso.categoria.toLowerCase().contains(texto);
        }).toList();

        return Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFF003B73),
            foregroundColor: Colors.white,
            title: const Text(
              'INNOVA STORE',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                tooltip: 'Mis favoritos',
                icon: const Icon(Icons.favorite),
                onPressed: snapshot.hasData &&
                        snapshot.connectionState ==
                            ConnectionState.done
                    ? () {
                        final seleccionados = todos
                            .where(
                              (curso) =>
                                  favoritos.contains(curso.id),
                            )
                            .toList();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FavoritosScreen(
                              favoritos: seleccionados,
                            ),
                          ),
                        );
                      }
                    : null,
              ),
              IconButton(
                tooltip: 'Cambiar tema',
                onPressed: widget.cambiarTema,
                icon: Icon(
                  oscuro ? Icons.light_mode : Icons.dark_mode,
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF003B73),
                      Color(0xFF1264A3),
                    ],
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Impulsa tu futuro profesional',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Instituto Ecuatoriano para la Innovación',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Descubre nuestros cursos y diplomados',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  onChanged: (valor) {
                    setState(() {
                      busqueda = valor;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Buscar capacitaciones...',
                    prefixIcon: const Icon(Icons.search),
                    errorText: errorBusqueda,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    filled: true,
                  ),
                ),
              ),
              Expanded(
                child: Builder(
                  builder: (context) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.wifi_off,
                              size: 60,
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              'Error al cargar los cursos',
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: recargar,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Reintentar'),
                            ),
                          ],
                        ),
                      );
                    }

                    if (lista.isEmpty) {
                      return const Center(
                        child: Text(
                          'No se encontraron programas',
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: lista.length,
                      itemBuilder: (context, index) {
                        final curso = lista[index];
                        final favorito =
                            favoritos.contains(curso.id);

                        return Card(
                          margin:
                              const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                          ),
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(16),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetalleScreen(
                                    curso: curso,
                                  ),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 70,
                                    decoration: BoxDecoration(
                                      color:
                                          const Color(0xFF003B73),
                                      borderRadius:
                                          BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      iconoCurso(curso.id),
                                      color: Colors.white,
                                      size: 32,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          curso.categoria,
                                          style: const TextStyle(
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          curso.nombre,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight:
                                                FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          '\$${curso.precio.toStringAsFixed(2)}',
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight:
                                                FontWeight.bold,
                                            color: oscuro
                                                ? Colors.lightBlueAccent
                                                : const Color(
                                                    0xFF003B73,
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: favorito
                                        ? 'Quitar favorito'
                                        : 'Guardar favorito',
                                    onPressed: guardando
                                        ? null
                                        : () {
                                            cambiarFavorito(
                                              curso.id,
                                            );
                                          },
                                    icon: Icon(
                                      favorito
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: Colors.red,
                                      size: 28,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
