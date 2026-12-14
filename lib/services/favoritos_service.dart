
import 'package:shared_preferences/shared_preferences.dart';

class FavoritosService {
  static const clave = 'cursos_favoritos';

  Future<List<int>> obtenerFavoritos() async {
    final prefs = await SharedPreferences.getInstance();
    final lista = prefs.getStringList(clave) ?? [];

    return lista.map(int.parse).toList();
  }

  Future<void> guardarFavoritos(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      clave,
      ids.map((id) => id.toString()).toList(),
    );
  }
}
