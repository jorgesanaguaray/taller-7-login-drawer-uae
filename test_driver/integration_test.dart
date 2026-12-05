import 'dart:io'; // Permite guardar las capturas recibidas del emulador.
import 'package:integration_test/integration_test_driver.dart'; // Conecta flutter drive con los resultados de Android.

Future<void> main() async { // Define el ejecutor de las pruebas de integración.
  await integrationDriver( // Ejecuta el recorrido y procesa sus resultados.
    responseDataCallback: (data) async { // Recibe los PNG producidos dentro del emulador.
      final directorio = Directory('docs/capturas'); // Elige la carpeta de evidencias del taller.
      await directorio.create(recursive: true); // Crea la carpeta si todavía no existe.
      final capturas = (data?['screenshots'] as List<dynamic>?) ?? <dynamic>[]; // Obtiene las capturas sin imprimir datos binarios.
      for (final dato in capturas) { // Recorre cada imagen guardada por la prueba.
        final captura = Map<String, dynamic>.from(dato as Map); // Convierte el resultado a un mapa tipado.
        final nombre = captura['screenshotName'] as String; // Recupera el nombre asignado a la pantalla.
        final bytes = List<int>.from(captura['bytes'] as List); // Recupera los bytes de la imagen PNG.
        final archivo = File('${directorio.path}/$nombre.png'); // Construye la ruta final de la evidencia.
        await archivo.writeAsBytes(bytes); // Guarda la captura dentro del proyecto.
      } // Termina el guardado de imágenes del recorrido.
    }, // Termina el procesamiento de los resultados de integración.
  ); // Completa el ejecutor y devuelve el estado de la prueba.
} // Termina el programa de soporte para flutter drive.
