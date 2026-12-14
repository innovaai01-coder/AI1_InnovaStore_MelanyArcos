
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/curso.dart';

class CursoService {
  final String url =
      'https://api.github.com/repos/innovaai01-coder/AI1_InnovaStore_MelanyArcos/contents/cursos.json';

  Future<List<Curso>> obtenerCursos() async {
    final respuesta = await http
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 15));

    if (respuesta.statusCode == 200) {
      final archivo = jsonDecode(respuesta.body);
      final contenido = (archivo['content'] as String)
          .replaceAll(RegExp(r'\s'), '');

      final texto = utf8.decode(base64Decode(contenido));
      final List<dynamic> datos = jsonDecode(texto);

      return datos
          .map((dato) => Curso.fromJson(dato))
          .toList();
    } else {
      throw Exception('No se pudieron cargar los cursos');
    }
  }
}
