import 'package:flutter/material.dart'; // Importa los controles visuales y de navegación.
import 'aplicacion.dart'; // Importa el destino del acceso correcto.

class LoginScreen extends StatefulWidget { // Define el formulario con controladores propios.
  const LoginScreen({super.key}); // Recibe una clave opcional para identificar el login.

  @override // Implementa la creación del estado del formulario.
  State<LoginScreen> createState() => _LoginScreenState(); // Asocia el widget con su estado privado.
} // Finaliza el widget de login.

class _LoginScreenState extends State<LoginScreen> { // Gestiona los campos y su validación.
  final _usuarioController = TextEditingController(); // Permite leer el nombre de usuario.
  final _contrasenaController = TextEditingController(); // Permite leer la contraseña.

  Future<void> _ingresar() async { // Procesa la pulsación del botón Ingresar.
    FocusScope.of(context).unfocus(); // Oculta el teclado antes de mostrar el resultado.
    final usuario = _usuarioController.text; // Lee el usuario exactamente como fue escrito.
    final contrasena = _contrasenaController.text; // Lee la contraseña sin modificarla.
    final mensajero = ScaffoldMessenger.of(context); // Obtiene el encargado de mostrar los avisos.
    mensajero.removeCurrentSnackBar(); // Evita acumular avisos al pulsar varias veces.
    if (usuario == 'usuario' && contrasena == '1234') { // Comprueba las credenciales exactas del enunciado.
      await Navigator.push<void>( // Agrega la pantalla principal al historial de navegación.
        context, // Utiliza el navegador asociado al login.
        MaterialPageRoute<void>( // Define una ruta sin valor de retorno.
          builder: (context) => const AplicacionScreen(), // Construye la pantalla con el Drawer.
        ), // Finaliza la definición de la ruta principal.
      ); // Espera hasta que el usuario regrese al login.
      if (!mounted) return; // Evita usar controladores si el login ya fue eliminado.
      _usuarioController.clear(); // Limpia el usuario al regresar de la aplicación.
      _contrasenaController.clear(); // Limpia también la contraseña de la sesión terminada.
    } else { // Atiende los campos vacíos o cualquier credencial incorrecta.
      mensajero.showSnackBar( // Muestra el resultado de la validación fallida.
        const SnackBar(content: Text('Usuario o contraseña incorrectos.')), // Explica por qué no se ingresó.
      ); // Finaliza la presentación del error.
    } // Finaliza la condición de acceso.
  } // Finaliza el procesamiento del login.

  @override // Libera los recursos cuando el formulario se elimina.
  void dispose() { // Define la limpieza del estado del login.
    _usuarioController.dispose(); // Libera el controlador del usuario.
    _contrasenaController.dispose(); // Libera el controlador de la contraseña.
    super.dispose(); // Completa la limpieza heredada de State.
  } // Finaliza la liberación de recursos.

  @override // Construye los controles visibles del formulario.
  Widget build(BuildContext context) { // Recibe el contexto de la pantalla de login.
    return Scaffold( // Proporciona la barra superior, el cuerpo y los SnackBar.
      appBar: AppBar(title: const Text('Login')), // Identifica la pantalla inicial.
      body: SafeArea( // Protege el formulario de las zonas del sistema.
        child: LayoutBuilder( // Consulta el espacio disponible incluso con el teclado abierto.
          builder: (context, restricciones) { // Recibe los límites actuales de la pantalla.
            return SingleChildScrollView( // Permite desplazar el formulario si hay poco espacio.
              padding: const EdgeInsets.all(24), // Separa los campos de los bordes.
              child: ConstrainedBox( // Conserva el centrado cuando hay espacio suficiente.
                constraints: BoxConstraints(minHeight: (restricciones.maxHeight - 48).clamp(0, double.infinity)), // Reserva el alto útil sin imponer un alto fijo.
                child: Center( // Centra el formulario en la pantalla.
                  child: ConstrainedBox( // Limita el ancho para teléfonos y navegadores.
                    constraints: const BoxConstraints(maxWidth: 400), // Evita campos demasiado anchos en web.
                    child: Column( // Organiza los campos y el botón verticalmente.
                      mainAxisSize: MainAxisSize.min, // Usa únicamente el alto necesario.
                      crossAxisAlignment: CrossAxisAlignment.stretch, // Extiende los controles al mismo ancho.
                      children: [ // Inicia los controles del formulario.
                        TextField( // Permite escribir el usuario solicitado por el taller.
                          key: const Key('usuario'), // Identifica el campo en las pruebas.
                          controller: _usuarioController, // Conecta la entrada con su controlador.
                          autocorrect: false, // Evita correcciones automáticas del usuario.
                          textInputAction: TextInputAction.next, // Facilita avanzar a la contraseña.
                          decoration: const InputDecoration(labelText: 'Usuario'), // Etiqueta el campo de usuario.
                        ), // Finaliza la entrada de usuario.
                        const SizedBox(height: 20), // Separa los dos campos.
                        TextField( // Permite escribir la contraseña del taller.
                          key: const Key('contrasena'), // Identifica el campo en las pruebas.
                          controller: _contrasenaController, // Conecta la contraseña con su controlador.
                          obscureText: true, // Oculta los caracteres de la contraseña.
                          autocorrect: false, // Evita alterar la contraseña automáticamente.
                          enableSuggestions: false, // Desactiva las sugerencias de contraseña.
                          textInputAction: TextInputAction.done, // Presenta la acción final del teclado.
                          onSubmitted: (_) => _ingresar(), // Permite ingresar desde el teclado.
                          decoration: const InputDecoration(labelText: 'Contraseña'), // Etiqueta la entrada protegida.
                        ), // Finaliza la entrada de contraseña.
                        const SizedBox(height: 24), // Separa los campos del botón.
                        ElevatedButton( // Crea el botón requerido en el enunciado.
                          onPressed: _ingresar, // Ejecuta la validación de las credenciales.
                          child: const Text('Ingresar'), // Muestra el nombre exacto del botón.
                        ), // Finaliza el botón de acceso.
                      ], // Finaliza la lista de controles.
                    ), // Finaliza la columna del formulario.
                  ), // Finaliza el límite de ancho.
                ), // Finaliza el centrado del formulario.
              ), // Finaliza la restricción de altura mínima.
            ); // Devuelve el formulario adaptable y desplazable.
          }, // Finaliza la construcción según el espacio disponible.
        ), // Finaliza el cálculo del espacio disponible.
      ), // Finaliza el área protegida del formulario.
    ); // Devuelve la estructura completa del login.
  } // Finaliza la construcción de la pantalla de login.
} // Finaliza el estado del formulario de acceso.
