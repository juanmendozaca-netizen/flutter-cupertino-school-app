import 'package:flutter/cupertino.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final List<Map<String, String>> _faqs = [
    {
      'pregunta': '¿Cómo registro un nuevo alumno?',
      'respuesta':
          'Ve al menú principal y selecciona Registrar Alumno. Completa el formulario y guarda.',
    },
    {
      'pregunta': '¿Puedo eliminar un alumno registrado?',
      'respuesta':
          'Sí. Desde la lista de alumnos puedes eliminar cualquier registro.',
    },
    {
      'pregunta': '¿Los datos se guardan permanentemente?',
      'respuesta': 'No. Actualmente los datos se almacenan en memoria.',
    },
    {
      'pregunta': '¿Cómo cambio mi contraseña?',
      'respuesta': 'La aplicación actualmente no posee autenticación real.',
    },
    {
      'pregunta': '¿Cuántos alumnos puedo registrar?',
      'respuesta': 'No existe un límite establecido.',
    },
    {
      'pregunta': '¿Cómo cierro sesión correctamente?',
      'respuesta': 'Utiliza la opción Cerrar Sesión del menú principal.',
    },
    {
      'pregunta': '¿La aplicación funciona sin internet?',
      'respuesta': 'Sí. Funciona completamente de forma local.',
    },
  ];

  int? preguntaAbierta;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Preguntas Frecuentes'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: CupertinoColors.systemPurple.withOpacity(0.15),
              child: const Column(
                children: [
                  Icon(
                    CupertinoIcons.question_circle_fill,
                    size: 45,
                    color: CupertinoColors.systemPurple,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Centro de Ayuda',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _faqs.length,
                itemBuilder: (context, index) {
                  final faq = _faqs[index];

                  final expandido = preguntaAbierta == index;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(12),
                      border: expandido
                          ? Border.all(color: CupertinoColors.systemPurple)
                          : null,
                    ),
                    child: Column(
                      children: [
                        CupertinoButton(
                          padding: const EdgeInsets.all(14),
                          onPressed: () {
                            setState(() {
                              if (preguntaAbierta == index) {
                                preguntaAbierta = null;
                              } else {
                                preguntaAbierta = index;
                              }
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: CupertinoColors.systemPurple,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(
                                    color: CupertinoColors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Text(
                                  faq['pregunta']!,
                                  style: const TextStyle(
                                    color: CupertinoColors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              Icon(
                                expandido
                                    ? CupertinoIcons.chevron_up
                                    : CupertinoIcons.chevron_down,
                                color: CupertinoColors.systemPurple,
                              ),
                            ],
                          ),
                        ),

                        if (expandido)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.only(
                              left: 12,
                              right: 12,
                              bottom: 12,
                            ),
                            decoration: BoxDecoration(
                              color: CupertinoColors.systemPurple.withOpacity(
                                0.1,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              faq['respuesta']!,
                              style: const TextStyle(height: 1.5),
                            ),
                          ),
                      ],
                    ),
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
