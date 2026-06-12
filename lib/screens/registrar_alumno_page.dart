import 'package:flutter/cupertino.dart';
import '../data.dart';
import '../models/alumno.dart';

class RegistrarAlumnoPage extends StatefulWidget {
  const RegistrarAlumnoPage({super.key});

  @override
  State<RegistrarAlumnoPage> createState() => _RegistrarAlumnoPageState();
}

class _RegistrarAlumnoPageState extends State<RegistrarAlumnoPage> {
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  String _gradoSeleccionado = '1ro Primaria';

  final List<String> _grados = [
    '1ro Primaria',
    '2do Primaria',
    '3ro Primaria',
    '4to Primaria',
    '5to Primaria',
    '6to Primaria',
    '1ro Secundaria',
    '2do Secundaria',
    '3ro Secundaria',
    '4to Secundaria',
    '5to Secundaria',
  ];

  void _registrar() {
    final nombre = _nombreCtrl.text.trim();
    final apellido = _apellidoCtrl.text.trim();
    final email = _emailCtrl.text.trim();

    if (nombre.isEmpty || apellido.isEmpty || email.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (_) => const CupertinoAlertDialog(
          title: Text('Error'),
          content: Text('Completa todos los campos'),
        ),
      );

      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) Navigator.pop(context);
      });

      return;
    }

    final codigo = 'A${(listaAlumnos.length + 1).toString().padLeft(3, '0')}';

    final alumno = Alumno(
      nombre: nombre,
      apellido: apellido,
      email: email,
      grado: _gradoSeleccionado,
      codigo: codigo,
    );

    listaAlumnos.add(alumno);

    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Éxito'),
        content: Text('${alumno.nombreCompleto} registrado correctamente'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Aceptar'),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );

    _nombreCtrl.clear();
    _apellidoCtrl.clear();
    _emailCtrl.clear();

    setState(() {
      _gradoSeleccionado = '1ro Primaria';
    });
  }

  void _mostrarSelectorGrado() {
    int indiceSeleccionado = _grados.indexOf(_gradoSeleccionado);

    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 300,
        color: CupertinoColors.systemBackground,
        child: Column(
          children: [
            SizedBox(
              height: 250,
              child: CupertinoPicker(
                itemExtent: 40,
                scrollController: FixedExtentScrollController(
                  initialItem: indiceSeleccionado,
                ),
                onSelectedItemChanged: (index) {
                  setState(() {
                    _gradoSeleccionado = _grados[index];
                  });
                },
                children: _grados
                    .map((grado) => Center(child: Text(grado)))
                    .toList(),
              ),
            ),
            CupertinoButton(
              child: const Text('Aceptar'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Widget campo({
    required TextEditingController controller,
    required String placeholder,
  }) {
    return CupertinoTextField(
      controller: controller,
      placeholder: placeholder,
      padding: const EdgeInsets.all(14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Alumno'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Icon(
                CupertinoIcons.person_add,
                size: 80,
                color: CupertinoColors.activeGreen,
              ),

              const SizedBox(height: 20),

              campo(controller: _nombreCtrl, placeholder: 'Nombre'),

              const SizedBox(height: 15),

              campo(controller: _apellidoCtrl, placeholder: 'Apellido'),

              const SizedBox(height: 15),

              campo(controller: _emailCtrl, placeholder: 'Correo electrónico'),

              const SizedBox(height: 20),

              CupertinoButton(
                color: CupertinoColors.systemGrey5,
                onPressed: _mostrarSelectorGrado,
                child: Text(
                  _gradoSeleccionado,
                  style: const TextStyle(color: CupertinoColors.black),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  onPressed: _registrar,
                  child: const Text('GUARDAR ALUMNO'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
