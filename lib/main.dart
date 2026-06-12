import 'package:flutter/cupertino.dart';

// Asegúrate de que las rutas de importación coincidan con tus archivos reales
import 'screens/login_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/registrar_alumno_screen.dart';
import 'screens/listar_alumnos_screen.dart';
import 'screens/perfil_screen.dart';
import 'screens/preguntas_frecuentes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'App Escolar',
      debugShowCheckedModeBanner: false,
      
      theme: const CupertinoThemeData(
        brightness: Brightness.light, 
        primaryColor: CupertinoColors.systemBlue, 
        barBackgroundColor: CupertinoColors.systemBackground, 
        scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground, 
      ),
      
      // 1. Dejamos '/' como la ruta inicial por defecto
      initialRoute: '/',
      
      // 2. Mapeamos las rutas de modo que tanto '/' como '/login' apunten a la misma pantalla
      routes: {
        '/': (context) => const LoginScreen(), 
        '/login': (context) => const LoginScreen(), // Por si algún botón aún busca '/login'
        '/menu': (context) => const MenuScreen(),
        '/registrar': (context) => const RegistrarAlumnoScreen(),
        '/listar': (context) => const ListarAlumnosScreen(),
        '/perfil': (context) => const PerfilScreen(),
        '/faqs': (context) => const PreguntasFrecuentesScreen(),
      },
    );
  }
}