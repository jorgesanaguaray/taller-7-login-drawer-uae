import 'package:flutter/material.dart'; // Importa los widgets del menú y de la pantalla principal.

class AplicacionScreen extends StatelessWidget { // Define la pantalla principal sin estado mutable.
  const AplicacionScreen({super.key}); // Recibe una clave opcional para identificar la pantalla.

  void _cerrarSesion(BuildContext context) { // Define el regreso al formulario de acceso.
    final navegador = Navigator.of(context); // Obtiene el historial compartido con el login.
    navegador.pop(); // Cierra primero el Drawer abierto.
    navegador.pop(); // Retira Aplicación y muestra el login anterior.
  } // Finaliza la acción de cierre de sesión.

  @override // Implementa la construcción de la pantalla principal.
  Widget build(BuildContext context) { // Recibe el contexto de la ruta Aplicación.
    return Scaffold( // Organiza la barra, el menú y el mensaje de bienvenida.
      appBar: AppBar(title: const Text('Aplicación')), // Muestra el título y el botón de menú automático.
      drawer: Drawer( // Activa el menú lateral y su botón en el AppBar.
        child: SafeArea( // Protege las opciones de las zonas del sistema.
          top: false, // Permite extender el encabezado hacia la parte superior.
          child: ListView( // Permite desplazar el menú en pantallas pequeñas.
            padding: EdgeInsets.zero, // Alinea el encabezado con el borde superior.
            children: [ // Inicia los elementos del menú lateral.
              const DrawerHeader( // Presenta la identificación visual del usuario.
                decoration: BoxDecoration(color: Color(0xFF1976D2)), // Aplica el azul de la interfaz.
                child: Column( // Coloca el avatar encima de la etiqueta.
                  crossAxisAlignment: CrossAxisAlignment.start, // Alinea el encabezado a la izquierda.
                  children: [ // Inicia el contenido del encabezado.
                    CircleAvatar(child: Icon(Icons.person)), // Representa al usuario con un icono.
                    SizedBox(height: 12), // Separa el avatar de su etiqueta.
                    Text('Usuario', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), // Identifica el encabezado.
                  ], // Finaliza el contenido del encabezado.
                ), // Finaliza la columna del encabezado.
              ), // Finaliza el encabezado del Drawer.
              const ListTile( // Presenta la primera opción del taller.
                leading: Icon(Icons.home_outlined), // Identifica Inicio con una casa.
                title: Text('Inicio'), // Muestra el nombre de la primera opción.
              ), // Finaliza Inicio; este taller solo solicita presentar la opción.
              const ListTile( // Presenta la segunda opción del menú.
                leading: Icon(Icons.person_outline), // Identifica Perfil con una persona.
                title: Text('Perfil'), // Muestra el nombre de la segunda opción.
              ), // Finaliza la opción Perfil.
              const ListTile( // Presenta la tercera opción del menú.
                leading: Icon(Icons.settings_outlined), // Identifica Configuración con un engranaje.
                title: Text('Configuración'), // Muestra el nombre de la tercera opción.
              ), // Finaliza la opción Configuración.
              ListTile( // Presenta la opción para regresar al login.
                leading: const Icon(Icons.logout), // Identifica la salida de la aplicación.
                title: const Text('Cerrar sesión'), // Muestra el nombre de la cuarta opción.
                onTap: () => _cerrarSesion(context), // Cierra el menú y regresa al formulario inicial.
              ), // Finaliza la opción Cerrar sesión.
            ], // Finaliza la lista de elementos del Drawer.
          ), // Finaliza la lista desplazable del menú.
        ), // Finaliza el área protegida del menú lateral.
      ), // Finaliza el Drawer que activa el botón de menú.
      body: const SafeArea( // Protege el mensaje de las zonas del sistema.
        child: Center( // Centra el contenido de bienvenida.
          child: Padding( // Mantiene espacio alrededor del contenido.
            padding: EdgeInsets.all(24), // Separa el mensaje de los bordes.
            child: Column( // Coloca el icono encima del mensaje.
              mainAxisSize: MainAxisSize.min, // Usa solo la altura necesaria.
              children: [ // Inicia el contenido central de la aplicación.
                Icon(Icons.dashboard_outlined, size: 56, color: Color(0xFF1976D2)), // Representa la pantalla principal.
                SizedBox(height: 20), // Separa el icono del mensaje.
                Text('¡Bienvenido a la aplicación!', textAlign: TextAlign.center), // Presenta el saludo solicitado.
              ], // Finaliza el contenido central.
            ), // Finaliza la columna de bienvenida.
          ), // Finaliza el espacio alrededor del mensaje.
        ), // Finaliza el centrado del cuerpo.
      ), // Finaliza el área segura del cuerpo.
    ); // Devuelve la pantalla principal con sus cuatro opciones.
  } // Finaliza la construcción de Aplicación.
} // Finaliza la clase AplicacionScreen.
