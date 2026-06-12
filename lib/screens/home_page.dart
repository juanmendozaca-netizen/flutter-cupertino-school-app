import 'package:flutter/cupertino.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        'titulo': 'Mi Perfil',
        'subtitulo': 'Ver información de la cuenta',
        'icono': CupertinoIcons.person,
        'ruta': '/perfil',
      },
      {
        'titulo': 'Registrar Alumno',
        'subtitulo': 'Agregar un nuevo alumno',
        'icono': CupertinoIcons.person_add,
        'ruta': '/registrar',
      },
      {
        'titulo': 'Listar Alumnos',
        'subtitulo': 'Ver alumnos registrados',
        'icono': CupertinoIcons.group,
        'ruta': '/alumnos',
      },
      {
        'titulo': 'Preguntas Frecuentes',
        'subtitulo': 'Ayuda y soporte',
        'icono': CupertinoIcons.question_circle,
        'ruta': '/faq',
      },
      {
        'titulo': 'Cerrar Sesión',
        'subtitulo': 'Salir de la aplicación',
        'icono': CupertinoIcons.square_arrow_right,
        'ruta': '/logout',
      },
    ];

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('EscuelaApp')),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: CupertinoColors.systemBlue,
              child: const Column(
                children: [
                  Icon(
                    CupertinoIcons.person_crop_circle_fill,
                    size: 80,
                    color: CupertinoColors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Bienvenido Administrador',
                    style: TextStyle(
                      color: CupertinoColors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'admin@escuela.edu',
                    style: TextStyle(color: CupertinoColors.white),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];

                  return CupertinoListTile(
                    title: Text(item['titulo']),
                    subtitle: Text(item['subtitulo']),
                    leading: Icon(item['icono']),
                    trailing: const Icon(CupertinoIcons.forward),
                    onTap: () {
                      if (item['ruta'] == '/logout') {
                        showCupertinoDialog(
                          context: context,
                          builder: (context) => CupertinoAlertDialog(
                            title: const Text('Cerrar Sesión'),
                            content: const Text(
                              '¿Deseas salir de la aplicación?',
                            ),
                            actions: [
                              CupertinoDialogAction(
                                child: const Text('Cancelar'),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              CupertinoDialogAction(
                                isDestructiveAction: true,
                                child: const Text('Salir'),
                                onPressed: () {
                                  Navigator.pop(context);

                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/login',
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      } else {
                        Navigator.pushNamed(context, item['ruta']);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
