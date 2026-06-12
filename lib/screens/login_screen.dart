import 'package:flutter/cupertino.dart';
import 'menu_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _contrasenaController = TextEditingController();

  void _iniciarSesion() {
    // Cambiado a CupertinoPageRoute para la animación nativa de iOS
    Navigator.pushReplacement(
      context,
      CupertinoPageRoute(builder: (context) => const MenuScreen()),
    );
  }

  @override
  void dispose() {
    _correoController.dispose();
    _contrasenaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      // Mantenemos el color guinda/rojo de fondo original usando CupertinoColors
      backgroundColor: const Color.fromARGB(255, 14, 11, 173),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ícono nativo de iOS (CupertinoIcons)
              const Icon(
                CupertinoIcons.book_solid,
                size: 80,
                color: CupertinoColors.white,
              ),
              const SizedBox(height: 16),
              const Text(
                'App Escolar',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                  letterSpacing: -0.5, // Estilo tipográfico típico de iOS
                ),
              ),
              const SizedBox(height: 40),

              // Contenedor estilizado tipo iOS (Sustituye al Card de Material)
              Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  borderRadius: BorderRadius.circular(20), // Bordes más redondeados en iOS
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      const Text(
                        'Iniciar Sesión',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600, // Peso intermedio clásico de Apple
                          color: CupertinoColors.systemBlue,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Campo correo estilo iOS
                      CupertinoTextField(
                        controller: _correoController,
                        keyboardType: TextInputType.emailAddress,
                        placeholder: 'Correo electrónico',
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 12.0),
                          child: Icon(
                            CupertinoIcons.mail,
                            color: CupertinoColors.systemGrey,
                            size: 22,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          color: CupertinoColors.extraLightBackgroundGray,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Campo contraseña estilo iOS
                      CupertinoTextField(
                        controller: _contrasenaController,
                        obscureText: true,
                        placeholder: 'Contraseña',
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 12.0),
                          child: Icon(
                            CupertinoIcons.lock,
                            color: CupertinoColors.systemGrey,
                            size: 22,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          color: CupertinoColors.extraLightBackgroundGray,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Botón ingresar estilo iOS
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: CupertinoButton.filled(
                          onPressed: _iniciarSesion,
                          borderRadius: BorderRadius.circular(12),
                          // Cambiado al naranja que tenías o puedes usar CupertinoColors.activeOrange
                          child: const Text(
                            'Ingresar',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}