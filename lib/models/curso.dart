
class Curso {
  final int id;
  final String nombre;
  final String descripcion;
  final String categoria;
  final double precio;
  final String imagen;

  const Curso({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.categoria,
    required this.precio,
    required this.imagen,
  });

  factory Curso.fromJson(Map<String, dynamic> json) {
    return Curso(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String? ?? '',
      descripcion: json['descripcion'] as String? ?? '',
      categoria: json['categoria'] as String? ?? '',
      precio: (json['precio'] as num).toDouble(),
      imagen: json['imagen'] as String? ?? '',
    );
  }
}
