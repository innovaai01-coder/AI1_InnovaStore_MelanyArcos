
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/inicio_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  runApp(InnovaStore(prefs: prefs));
}

class InnovaStore extends StatefulWidget {
  final SharedPreferences prefs;

  const InnovaStore({
    super.key,
    required this.prefs,
  });

  @override
  State<InnovaStore> createState() => _InnovaStoreState();
}

class _InnovaStoreState extends State<InnovaStore> {
  bool modoOscuro = false;

  @override
  void initState() {
    super.initState();

    modoOscuro =
        widget.prefs.getBool('modo_oscuro') ?? false;
  }

  Future<void> cambiarTema() async {
    setState(() {
      modoOscuro = !modoOscuro;
    });

    await widget.prefs.setBool(
      'modo_oscuro',
      modoOscuro,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'INNOVA STORE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF003B73),
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: const Color(0xFF003B73),
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: modoOscuro
          ? ThemeMode.dark
          : ThemeMode.light,
      home: InicioScreen(
        cambiarTema: cambiarTema,
      ),
    );
  }
}
