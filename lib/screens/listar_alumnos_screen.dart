import 'package:flutter/cupertino.dart';

class Alumno {
  final String nombre;
  final String apellido;
  final int edad;
  final String grado;
  final String sexo;

  Alumno({
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.grado,
    required this.sexo,
  });
}

class ListarAlumnosScreen extends StatelessWidget {
  const ListarAlumnosScreen({super.key});

  // Lista de alumnos de ejemplo
  static final List<Alumno> _alumnos = [
    Alumno(nombre: 'Carlos', apellido: 'Ramírez Torres', edad: 10, grado: '4to', sexo: 'M'),
    Alumno(nombre: 'María', apellido: 'López Flores', edad: 9, grado: '3ro', sexo: 'F'),
    Alumno(nombre: 'Diego', apellido: 'Mendoza Silva', edad: 11, grado: '5to', sexo: 'M'),
    Alumno(nombre: 'Lucía', apellido: 'García Pérez', edad: 8, grado: '2do', sexo: 'F'),
    Alumno(nombre: 'Andrés', apellido: 'Vargas Rojas', edad: 12, grado: '6to', sexo: 'M'),
    Alumno(nombre: 'Sofía', apellido: 'Torres Huanca', edad: 7, grado: '1ro', sexo: 'F'),
    Alumno(nombre: 'Miguel', apellido: 'Castillo Ríos', edad: 10, grado: '4to', sexo: 'M'),
    Alumno(nombre: 'Valeria', apellido: 'Quispe Mamani', edad: 9, grado: '3ro', sexo: 'F'),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground, // Fondo gris nativo de iOS
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Lista de Alumnos'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Contador de Alumnos en la parte superior (Estilo cabecera de sección iOS)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              color: CupertinoColors.transparent,
              child: Text(
                'TOTAL: ${_alumnos.length} ALUMNOS REGISTRADOS',
                style: const TextStyle(
                  fontSize: 12,
                  color: CupertinoColors.systemGrey,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // Contenedor de la lista unificada estilo iOS
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListView.separated(
                  itemCount: _alumnos.length,
                  separatorBuilder: (context, index) => const Padding(
                    padding: EdgeInsets.only(left: 64),
                    child: SizedBox(
                      height: 0.5,
                      child: DecoratedBox(decoration: BoxDecoration(
                        color: CupertinoColors.separator,
                      )),
                    ),
                  ),
                  itemBuilder: (context, index) {
                    final alumno = _alumnos[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Row(
                        children: [
                          // Avatar de Iniciales estilizado en iOS
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: alumno.sexo == 'F'
                                  ? CupertinoColors.systemPink.withOpacity(0.2)
                                  : CupertinoColors.systemBlue.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                alumno.nombre[0],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: alumno.sexo == 'F'
                                      ? CupertinoColors.systemPink
                                      : CupertinoColors.systemBlue,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Información del alumno
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${alumno.nombre} ${alumno.apellido}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: CupertinoColors.label,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Edad: ${alumno.edad} años  •  Grado: ${alumno.grado}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: CupertinoColors.secondaryLabel,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Indicador de grado a la derecha (Reemplaza al Chip de Material)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: CupertinoColors.systemGrey5,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              alumno.grado,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: CupertinoColors.secondaryLabel,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            // Botón inferior para regresar (Ajustado al diseño iOS)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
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
            ),
          ],
        ),
      ),
    );
  }
}