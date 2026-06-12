import 'package:flutter/cupertino.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  String? _errorMessage;

  void _login() {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Completa todos los campos';
      });
      return;
    }

    if (!email.contains('@')) {
      setState(() {
        _errorMessage = 'Correo inválido';
      });
      return;
    }

    if (password.length < 4) {
      setState(() {
        _errorMessage = 'Mínimo 4 caracteres';
      });
      return;
    }

    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Icon(
                  CupertinoIcons.book,
                  size: 90,
                  color: CupertinoColors.activeBlue,
                ),

                const SizedBox(height: 20),

                const Text(
                  'EscuelaApp',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Sistema de Gestión Escolar',
                  style: TextStyle(color: CupertinoColors.systemGrey),
                ),

                const SizedBox(height: 40),

                CupertinoTextField(
                  controller: _emailController,
                  placeholder: 'Correo electrónico',
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(CupertinoIcons.mail),
                  ),
                  padding: const EdgeInsets.all(14),
                ),

                const SizedBox(height: 15),

                CupertinoTextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  placeholder: 'Contraseña',
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: Icon(CupertinoIcons.lock),
                  ),
                  suffix: CupertinoButton(
                    padding: EdgeInsets.zero,
                    child: Icon(
                      _obscurePassword
                          ? CupertinoIcons.eye_slash
                          : CupertinoIcons.eye,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  padding: const EdgeInsets.all(14),
                ),

                const SizedBox(height: 15),

                if (_errorMessage != null)
                  Text(
                    _errorMessage!,
                    style: const TextStyle(color: CupertinoColors.systemRed),
                  ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    onPressed: _login,
                    child: const Text('INGRESAR'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
