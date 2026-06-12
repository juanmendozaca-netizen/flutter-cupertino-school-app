import 'package:flutter/cupertino.dart';

import 'screens/login_page.dart';
import 'screens/home_page.dart';
import 'screens/perfil_page.dart';
import 'screens/registrar_alumno_page.dart';
import 'screens/listar_alumnos_page.dart';
import 'screens/faq_page.dart';

void main() {
  runApp(const EscuelaApp());
}

class EscuelaApp extends StatelessWidget {
  const EscuelaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'EscuelaApp',
      theme: const CupertinoThemeData(
        primaryColor: CupertinoColors.activeBlue,
        brightness: Brightness.light,
      ),

      home: const LoginPage(),

      routes: {
        '/home': (context) => const HomePage(),
        '/perfil': (context) => const PerfilPage(),
        '/registrar': (context) => const RegistrarAlumnoPage(),
        '/alumnos': (context) => const ListarAlumnosPage(),
        '/faq': (context) => const FaqPage(),
      },
    );
  }
}
