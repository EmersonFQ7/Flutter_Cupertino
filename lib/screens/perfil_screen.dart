import 'package:flutter/cupertino.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground, // Fondo gris limpio de iOS
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Perfil de Usuario'),
        // Nota: iOS maneja el botón 'Back' automáticamente con el estilo de Apple
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 16),
              
              // Avatar estilo iOS (Foto de perfil circular limpia)
              Center(
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: const BoxDecoration(
                    color: CupertinoColors.systemBlue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    CupertinoIcons.person_fill, 
                    size: 70, 
                    color: CupertinoColors.white
                  ),
                ),
              ),
              const SizedBox(height: 28),

              // Bloque unificado de datos (Estilo Formulario de lectura de iOS)
              Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildCupertinoDatoRow(
                      icon: CupertinoIcons.person_crop_rectangle,
                      iconColor: CupertinoColors.systemBlue,
                      label: 'Nombre',
                      valor: 'Juan Pérez García',
                    ),
                    _buildDivider(),
                    _buildCupertinoDatoRow(
                      icon: CupertinoIcons.gift,
                      iconColor: CupertinoColors.systemPink,
                      label: 'Edad',
                      valor: '35 años',
                    ),
                    _buildDivider(),
                    _buildCupertinoDatoRow(
                      icon: CupertinoIcons.person_2,
                      iconColor: CupertinoColors.systemTeal,
                      label: 'Sexo',
                      valor: 'Masculino',
                    ),
                    _buildDivider(),
                    _buildCupertinoDatoRow(
                      icon: CupertinoIcons.shield,
                      iconColor: CupertinoColors.systemOrange,
                      label: 'Rol',
                      valor: 'Administrador',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Botón volver al menú (Adaptado al diseño plano y elegante de iOS)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: CupertinoButton.filled(
                  onPressed: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(12),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(CupertinoIcons.left_chevron, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Volver al Menú',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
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

  // Widget de fila de datos para agrupar en un contenedor nativo
  Widget _buildCupertinoDatoRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String valor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Icono con caja de color suave detrás
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          
          // Etiquetas de texto organizadas verticalmente
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12, 
                    color: CupertinoColors.systemGrey, 
                    fontWeight: FontWeight.w500
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 16,
                    color: CupertinoColors.label,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Divisor ultra-fino característico de Apple
  Widget _buildDivider() {
  return const Padding(
    padding: EdgeInsets.only(left: 54),
    child: SizedBox( // Usamos SizedBox en lugar de Container para que el 'const' funcione perfectamente
      height: 0.5,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: CupertinoColors.separator,
        ),
      ),
    ),
  );
}
}