import 'package:flutter/cupertino.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Menú Principal'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Encabezado de Usuario libre de errores de const
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: CupertinoColors.activeBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.person_fill, 
                      size: 36, 
                      color: CupertinoColors.white
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bienvenido',
                        style: TextStyle(fontSize: 14, color: CupertinoColors.systemGrey),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Administrador',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.label,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Opciones del Menú Principal
            _buildMenuOption(
              context: context,
              icon: CupertinoIcons.person_badge_plus,
              title: 'Registrar Alumno',
              route: '/registrar',
            ),
            _buildMenuOption(
              context: context,
              icon: CupertinoIcons.list_bullet,
              title: 'Listar Alumnos',
              route: '/listar',
            ),
            _buildMenuOption(
              context: context,
              icon: CupertinoIcons.person_crop_circle,
              title: 'Perfil de Usuario',
              route: '/perfil',
            ),
            _buildMenuOption(
              context: context,
              icon: CupertinoIcons.question_circle,
              title: 'Preguntas Frecuentes',
              route: '/faqs',
            ),
            
            const SizedBox(height: 40),

            // Botón Cerrar Sesión
            CupertinoButton(
              color: const Color.fromARGB(255, 22, 15, 206),
              borderRadius: BorderRadius.circular(12),
              onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
              child: const Text('Cerrar Sesión'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground.resolveFrom(context),
        borderRadius: BorderRadius.circular(12),
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        onPressed: () => Navigator.pushNamed(context, route),
        child: Row(
          children: [
            Icon(icon, color: CupertinoColors.activeBlue, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: CupertinoColors.label,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_forward,
              color: CupertinoColors.systemGrey3,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}