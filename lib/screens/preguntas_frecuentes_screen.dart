import 'package:flutter/cupertino.dart';

class Pregunta {
  final String pregunta;
  final String respuesta;

  Pregunta({required this.pregunta, required this.respuesta});
}

class PreguntasFrecuentesScreen extends StatefulWidget {
  const PreguntasFrecuentesScreen({super.key});

  @override
  State<PreguntasFrecuentesScreen> createState() =>
      _PreguntasFrecuentesScreenState();
}

class _PreguntasFrecuentesScreenState extends State<PreguntasFrecuentesScreen> {
  final List<Pregunta> _preguntas = [
    Pregunta(
      pregunta: '¿Cómo registro un nuevo alumno?',
      respuesta:
          'Ve al Menú Principal y selecciona "Registrar Alumno". Completa el formulario con los datos del estudiante y presiona el botón "Registrar Alumno".',
    ),
    Pregunta(
      pregunta: '¿Cómo puedo ver la lista de alumnos?',
      respuesta:
          'Desde el Menú Principal, selecciona "Listar Alumnos". Ahí encontrarás todos los estudiantes registrados en el sistema.',
    ),
    Pregunta(
      pregunta: '¿Cómo cambio mi contraseña?',
      respuesta:
          'Actualmente esta función está en desarrollo. Próximamente podrás cambiar tu contraseña desde la sección de Perfil de Usuario.',
    ),
    Pregunta(
      pregunta: '¿Puedo editar los datos de un alumno?',
      respuesta:
          'Sí, próximamente se habilitará la edición desde la lista de alumnos. Por ahora puedes ver la información registrada.',
    ),
    Pregunta(
      pregunta: '¿Qué debo hacer si olvidé mi contraseña?',
      respuesta:
          'Contacta al administrador del sistema para que pueda restablecer tu contraseña de acceso.',
    ),
    Pregunta(
      pregunta: '¿Cómo cierro sesión de forma segura?',
      respuesta:
          'En el Menú Principal, desplázate hacia abajo y encontrarás el botón rojo "Cerrar Sesión". Al presionarlo serás redirigido al Login.',
    ),
  ];

  // Para controlar cuál panel está abierto
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Preguntas Frecuentes'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Cabecera / Info estilo iOS (Banner discreto superior)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
              color: CupertinoColors.transparent,
              child: const Row(
                children: [
                  Icon(
                    CupertinoIcons.question_circle,
                    color: CupertinoColors.systemGrey,
                    size: 22,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '¿Tienes dudas? Aquí encontrarás las respuestas más comunes.',
                      style: TextStyle(
                        fontSize: 13,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Lista unificada de Preguntas Frecuentes estilo Acordeón iOS
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListView.separated(
                  itemCount: _preguntas.length,
                  // CORREGIDO: Se añadió el 'return' que faltaba aquí
                  separatorBuilder: (context, index) => const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: SizedBox(
                      height: 0.5,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: CupertinoColors.separator,
                        ),
                      ),
                    ),
                  ),
                  itemBuilder: (context, index) {
                    final item = _preguntas[index];
                    final estaExpandido = _expandedIndex == index;

                    return CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        setState(() {
                          _expandedIndex = estaExpandido ? null : index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Fila del Título/Pregunta
                            Row(
                              children: [
                                // Número indicador plano
                                Text(
                                  '${index + 1}.',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: CupertinoColors.systemBlue,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    item.pregunta,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                      color: CupertinoColors.label,
                                    ),
                                  ),
                                ),
                                // Chevron que rota según el estado abierto/cerrado
                                Icon(
                                  estaExpandido
                                      ? CupertinoIcons.chevron_down
                                      : CupertinoIcons.chevron_forward,
                                  color: CupertinoColors.systemGrey3,
                                  size: 16,
                                ),
                              ],
                            ),

                            // Bloque de Respuesta Animado Condicional
                            if (estaExpandido) ...[
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.only(left: 22),
                                child: Text(
                                  item.respuesta,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: CupertinoColors.secondaryLabel,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Botón inferior para regresar al menú
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: CupertinoButton(
                  color: CupertinoColors.systemGrey5,
                  // CORREGIDO: Navegación segura con verificación de historial
                  onPressed: () {
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    } else {
                      Navigator.pushReplacementNamed(context, '/menu');
                    }
                  },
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
            ),
          ],
        ),
      ),
    );
  }
}