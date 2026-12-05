import 'package:flutter/material.dart'; // Importa los widgets de Material Design.
import 'diseno/login.dart'; // Importa la pantalla inicial del taller.

void main() { // Define el punto de entrada de la aplicación.
  runApp(const Taller7App()); // Inicia el árbol de widgets de Flutter.
} // Finaliza la función principal.

class Taller7App extends StatelessWidget { // Configura la aplicación sin estado mutable.
  const Taller7App({super.key}); // Recibe una clave opcional para identificar la aplicación.

  @override // Implementa la construcción requerida por StatelessWidget.
  Widget build(BuildContext context) { // Recibe el contexto del árbol de widgets.
    return MaterialApp( // Crea el navegador, el tema y la pantalla inicial.
      title: 'Taller 7 - Grupo 6', // Identifica la aplicación del grupo.
      debugShowCheckedModeBanner: false, // Oculta la cinta de depuración.
      theme: ThemeData( // Comparte la apariencia entre las pantallas.
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1976D2)), // Define el azul del ejemplo.
        scaffoldBackgroundColor: Colors.white, // Mantiene un fondo claro y legible.
        appBarTheme: const AppBarTheme( // Unifica el estilo de las barras superiores.
          backgroundColor: Color(0xFF1976D2), // Aplica el azul de la interfaz.
          foregroundColor: Colors.white, // Muestra títulos e iconos en blanco.
        ), // Finaliza el estilo de las barras superiores.
        inputDecorationTheme: const InputDecorationTheme( // Unifica el estilo de los campos.
          border: OutlineInputBorder(), // Delimita cada entrada con un borde.
        ), // Finaliza el estilo de los campos.
        elevatedButtonTheme: ElevatedButtonThemeData( // Configura el botón Ingresar.
          style: ElevatedButton.styleFrom( // Construye el estilo del botón principal.
            backgroundColor: const Color(0xFF1976D2), // Colorea el botón de azul.
            foregroundColor: Colors.white, // Hace legible su texto.
            minimumSize: const Size.fromHeight(48), // Facilita pulsar el botón en Android.
          ), // Finaliza el estilo del botón.
        ), // Finaliza el tema de los botones elevados.
      ), // Finaliza el tema compartido.
      home: const LoginScreen(), // Presenta el login al iniciar la aplicación.
    ); // Devuelve la aplicación configurada.
  } // Finaliza la construcción del widget principal.
} // Finaliza la clase Taller7App.
