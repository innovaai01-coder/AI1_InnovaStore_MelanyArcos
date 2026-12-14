# INNOVA STORE
Catálogo académico de cursos y diplomados de INNOVA AI en Flutter. Consume el catálogo JSON mediante GitHub REST API.

## Autora
- Melany Alejandra Arcos Lomas — `innovaai01-coder`
- Programación para Dispositivos Móviles (IV), Universidad ECOTEC
- Docente: Gregorio Cruz
- Colaboradores: pendientes de confirmación.

## Capturas reales
![Catálogo](evidencias/catalogo.jpg)
![Detalle](evidencias/detalle.jpg)

## Funcionalidades
Catálogo de cuatro programas, detalles, búsqueda con dos validaciones manuales, favoritos y modo claro/oscuro. Catálogo y detalle comprobados en Chrome; pruebas de persistencia, error y tercera pantalla pendientes de documentar. La validación usa TextField, no Form + TextFormField todavía.

## Tecnologías
Flutter, Dart, Material 3, http, shared_preferences, Git y GitHub. El archivo `cursos.json` se consulta a través de la API de contenidos de GitHub y se transforma en objetos `Curso`.

## Ejecutar
```bash
git clone https://github.com/innovaai01-coder/AI1_InnovaStore_MelanyArcos.git
cd AI1_InnovaStore_MelanyArcos
flutter pub get
flutter run -d chrome --web-port=8080
```

## Investigación: tema claro/oscuro persistente
La selección de tema se representa con un booleano `modo_oscuro`. `MaterialApp` contiene dos temas y utiliza `themeMode` para elegir uno. `SharedPreferences` recupera la preferencia al iniciar y la guarda al cambiar de tema. Se instala con `flutter pub add shared_preferences`.

```dart
modoOscuro = widget.prefs.getBool('modo_oscuro') ?? false;
await widget.prefs.setBool('modo_oscuro', modoOscuro);
```
La dificultad técnica observada fue la falta de soporte de enlaces simbólicos en Windows; se habilitó el modo de desarrollador y se ejecutó `flutter pub get`.

Fuentes técnicas para revisión:
- https://docs.flutter.dev/cookbook/design/themes
- https://api.flutter.dev/flutter/material/MaterialApp/themeMode.html
- https://pub.dev/packages/shared_preferences
- https://docs.github.com/en/rest/repos/contents

## Colaboración
No se han confirmado compañeros, PR ni revisiones. No se atribuyen contribuciones no realizadas.

## Uso de IA
Se utilizó ChatGPT como apoyo amplio para generar y explicar código, solucionar errores y preparar documentación. La estudiante debe revisar y comprender cada archivo y completar la declaración firmada del informe.


## Video de demostración

[Ver video de funcionamiento de INNOVA STORE](https://drive.google.com/file/d/1IVT_L5UbvWHmn3Wc1tIl7C8BkW_NdGY3/view?usp=sharing)
