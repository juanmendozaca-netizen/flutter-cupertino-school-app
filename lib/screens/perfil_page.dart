import 'package:flutter/cupertino.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Mi Perfil')),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Container(
                width: 110,
                height: 110,
                decoration: const BoxDecoration(
                  color: CupertinoColors.activeBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CupertinoIcons.person_fill,
                  color: CupertinoColors.white,
                  size: 60,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Administrador General',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              const Text(
                'admin@escuela.edu',
                style: TextStyle(color: CupertinoColors.systemGrey),
              ),

              const SizedBox(height: 30),

              _infoCard(),

              const SizedBox(height: 20),

              _estadisticasCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          _item(
            CupertinoIcons.person,
            'Nombre Completo',
            'Juan Mendoza Calderon',
          ),
          _divider(),
          _item(CupertinoIcons.mail, 'Email', 'juan.admin@escuela.edu'),
          _divider(),
          _item(CupertinoIcons.phone, 'Teléfono', '+51 987 654 321'),
          _divider(),
          _item(CupertinoIcons.briefcase, 'Cargo', 'Administrador'),
          _divider(),
          _item(CupertinoIcons.calendar, 'Miembro desde', 'Enero 2024'),
        ],
      ),
    );
  }

  Widget _estadisticasCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Text(
            'Estadísticas',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _stat('3', 'Alumnos'),
              _stat('5', 'Cursos'),
              _stat('12', 'Reportes'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(icon, color: CupertinoColors.activeBlue),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 12,
                    color: CupertinoColors.systemGrey,
                  ),
                ),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String valor, String texto) {
    return Column(
      children: [
        Text(
          valor,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: CupertinoColors.activeBlue,
          ),
        ),
        Text(texto, style: const TextStyle(color: CupertinoColors.systemGrey)),
      ],
    );
  }

  Widget _divider() {
    return Container(height: 0.5, color: CupertinoColors.systemGrey4);
  }
}
