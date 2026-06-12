import 'package:flutter/cupertino.dart';
import '../data.dart';

class ListarAlumnosPage extends StatefulWidget {
  const ListarAlumnosPage({super.key});

  @override
  State<ListarAlumnosPage> createState() => _ListarAlumnosPageState();
}

class _ListarAlumnosPageState extends State<ListarAlumnosPage> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Alumnos (${listaAlumnos.length})'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.refresh),
          onPressed: () {
            setState(() {});
          },
        ),
      ),
      child: SafeArea(
        child: listaAlumnos.isEmpty
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      CupertinoIcons.person_2,
                      size: 80,
                      color: CupertinoColors.systemGrey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'No hay alumnos registrados',
                      style: TextStyle(color: CupertinoColors.systemGrey),
                    ),
                  ],
                ),
              )
            : Stack(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.only(
                      top: 10,
                      left: 10,
                      right: 10,
                      bottom: 90,
                    ),
                    itemCount: listaAlumnos.length,
                    itemBuilder: (context, index) {
                      final alumno = listaAlumnos[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.systemGrey6,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
  width: 45,
  height: 45,
  decoration: const BoxDecoration(
    color: CupertinoColors.activeBlue,
    shape: BoxShape.circle,
  ),
  alignment: Alignment.center,
  child: Text(
    alumno.nombre[0].toUpperCase(),
    style: const TextStyle(
      color: CupertinoColors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
),
                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    alumno.nombreCompleto,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(alumno.email),

                                  const SizedBox(height: 4),

                                  Text(alumno.grado),

                                  Text(
                                    alumno.codigo,
                                    style: const TextStyle(
                                      color: CupertinoColors.systemGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              child: const Icon(
                                CupertinoIcons.delete,
                                color: CupertinoColors.destructiveRed,
                              ),
                              onPressed: () {
                                showCupertinoDialog(
                                  context: context,
                                  builder: (_) => CupertinoAlertDialog(
                                    title: const Text('Eliminar Alumno'),
                                    content: Text(
                                      '¿Eliminar a ${alumno.nombreCompleto}?',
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
                                        child: const Text('Eliminar'),
                                        onPressed: () {
                                          setState(() {
                                            listaAlumnos.removeAt(index);
                                          });

                                          Navigator.pop(context);
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: CupertinoButton.filled(
                      onPressed: () async {
                        await Navigator.pushNamed(context, '/registrar');

                        setState(() {});
                      },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(CupertinoIcons.add),
                          SizedBox(width: 5),
                          Text('Agregar'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
