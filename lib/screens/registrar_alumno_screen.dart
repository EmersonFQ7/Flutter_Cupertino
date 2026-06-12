import 'package:flutter/cupertino.dart';

class RegistrarAlumnoScreen extends StatefulWidget {
  const RegistrarAlumnoScreen({super.key});

  @override
  State<RegistrarAlumnoScreen> createState() => _RegistrarAlumnoScreenState();
}

class _RegistrarAlumnoScreenState extends State<RegistrarAlumnoScreen> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidoController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  String _sexoSeleccionado = 'Masculino';
  String _gradoSeleccionado = '1ro';

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _edadController.dispose();
    _correoController.dispose();
    super.dispose();
  }

  // Alerta nativa de iOS en lugar de SnackBar
  void _registrar() {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: const Text('Registro Exitoso'),
        content: const Text('Alumno registrado correctamente.'),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  // Selector estilo iOS (Action Sheet) para Reemplazar el Dropdown de Material
  void _mostrarSelector({
    required String titulo,
    required List<String> opciones,
    required String valorActual,
    required ValueChanged<String> onSeleccionado,
  }) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text(titulo),
        actions: opciones.map((String opcion) {
          return CupertinoActionSheetAction(
            // Corregido: En CupertinoActionSheetAction se usa 'isDefaultAction' o 'isDestructiveAction'
            // Si quieres resaltar el seleccionado, puedes usar 'isDefaultAction' cuando coincida
            isDefaultAction: opcion == valorActual,
            onPressed: () {
              onSeleccionado(opcion);
              Navigator.pop(context);
            },
            child: Text(opcion),
          );
        }).toList(),
        cancelButton: CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Alumno'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 8.0, bottom: 8.0, top: 8.0),
                child: Text(
                  'DATOS DEL ALUMNO',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: CupertinoColors.systemGrey, // Subtítulos pequeños en mayúsculas estilo iOS
                  ),
                ),
              ),

              // Bloque Unificado de Formulario Estilo Ajustes iOS
              Container(
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    // Campo Nombre
                    _buildCupertinoInputRow(
                      placeholder: 'Nombre',
                      controller: _nombreController,
                    ),
                    _buildDivider(),

                    // Campo Apellido
                    _buildCupertinoInputRow(
                      placeholder: 'Apellido',
                      controller: _apellidoController,
                    ),
                    _buildDivider(),

                    // Campo Edad
                    _buildCupertinoInputRow(
                      placeholder: 'Edad',
                      controller: _edadController,
                      keyboardType: TextInputType.number,
                    ),
                    _buildDivider(),

                    // Campo Correo
                    _buildCupertinoInputRow(
                      placeholder: 'Correo electrónico',
                      controller: _correoController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    _buildDivider(),

                    // Selector de Sexo (Reemplazo del Dropdown)
                    _buildCupertinoPickerRow(
                      label: 'Sexo',
                      valor: _sexoSeleccionado,
                      onTap: () => _mostrarSelector(
                        titulo: 'Selecciona el Sexo',
                        opciones: ['Masculino', 'Femenino', 'Otro'],
                        valorActual: _sexoSeleccionado,
                        onSeleccionado: (val) => setState(() => _sexoSeleccionado = val),
                      ),
                    ),
                    _buildDivider(),

                    // Selector de Grado (Reemplazo del Dropdown)
                    _buildCupertinoPickerRow(
                      label: 'Grado',
                      valor: _gradoSeleccionado,
                      onTap: () => _mostrarSelector(
                        titulo: 'Selecciona el Grado',
                        opciones: ['1ro', '2do', '3ro', '4to', '5to', '6to'],
                        valorActual: _gradoSeleccionado,
                        onSeleccionado: (val) => setState(() => _gradoSeleccionado = val),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Botón Guardar principal estilo iOS
              SizedBox(
                width: double.infinity,
                height: 50,
                child: CupertinoButton.filled(
                  onPressed: _registrar,
                  borderRadius: BorderRadius.circular(12),
                  child: const Text(
                    'Registrar Alumno',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Botón Secundario Cancelar/Volver estilo iOS
              SizedBox(
                width: double.infinity,
                height: 50,
                child: CupertinoButton(
                  color: CupertinoColors.systemGrey5,
                  onPressed: () => Navigator.pop(context),
                  borderRadius: BorderRadius.circular(12),
                  child: const Text(
                    'Volver al Menú',
                    style: TextStyle(
                      color: CupertinoColors.systemBlue,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fila de Entrada de texto limpia nativa de Apple
  Widget _buildCupertinoInputRow({
    required String placeholder,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: CupertinoTextField(
        controller: controller,
        placeholder: placeholder,
        keyboardType: keyboardType,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(color: CupertinoColors.transparent), // Quita el borde individual
      ),
    );
  }

  // Fila que simula un botón para abrir el ActionSheet
  Widget _buildCupertinoPickerRow({
    required String label,
    required String valor,
    required VoidCallback onTap,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(color: CupertinoColors.label, fontSize: 16),
            ),
            Row(
              children: [
                Text(
                  valor,
                  style: const TextStyle(color: CupertinoColors.systemGrey, fontSize: 16),
                ),
                const SizedBox(width: 4),
                const Icon(
                  CupertinoIcons.chevron_up_chevron_down, // Corregido: Nombre correcto del icono en Cupertino
                  color: CupertinoColors.systemGrey3,
                  size: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Corregido: Se cambió 'Divider' de Material por un Container con color nativo de Cupertino
  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: Container(
        height: 0.5,
        color: CupertinoColors.separator.resolveFrom(context),
      ),
    );
  }
}