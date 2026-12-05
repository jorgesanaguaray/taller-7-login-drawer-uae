import 'package:flutter/material.dart'; // Permite examinar campos, rutas y opciones del menú.
import 'package:flutter_test/flutter_test.dart'; // Proporciona el ejecutor de pruebas de widgets.
import 'package:taller_7_login_drawer_uae/main.dart'; // Construye la aplicación real del Taller 7.
import 'package:taller_7_login_drawer_uae/diseno/login.dart'; // Identifica el formulario inicial.
import 'package:taller_7_login_drawer_uae/diseno/aplicacion.dart'; // Identifica la ruta principal.

const _usuario = Key('usuario'); // Localiza el campo de usuario sin depender del diseño.
const _contrasena = Key('contrasena'); // Localiza el campo de contraseña.

ScaffoldState _estructura(WidgetTester tester) { // Obtiene la estructura de la ruta principal.
  final pantalla = find.byType(AplicacionScreen); // Limita la búsqueda a la pantalla principal.
  final scaffold = find.descendant(of: pantalla, matching: find.byType(Scaffold)).first; // Localiza el Scaffold del Drawer.
  return tester.state<ScaffoldState>(scaffold); // Devuelve el estado del menú principal.
} // Termina la búsqueda del Scaffold.

Future<void> _enviar(WidgetTester tester, String usuario, String contrasena) async { // Completa y envía las credenciales de cada caso.
  await tester.enterText(find.byKey(_usuario), usuario); // Escribe el usuario de este intento.
  await tester.enterText(find.byKey(_contrasena), contrasena); // Escribe la contraseña de este intento.
  tester.testTextInput.hide(); // Oculta el teclado simulado antes de pulsar el botón.
  await tester.ensureVisible(find.text('Ingresar')); // Hace accesible el botón en pantallas pequeñas.
  await tester.tap(find.text('Ingresar')); // Ejecuta la validación del formulario.
  await tester.pumpAndSettle(); // Espera las animaciones y el posible cambio de ruta.
} // Termina la ayuda de envío.

Future<void> _abrirMenu(WidgetTester tester) async { // Abre el menú lateral de la aplicación.
  _estructura(tester).openDrawer(); // Utiliza el mismo Drawer del botón superior.
  await tester.pumpAndSettle(); // Espera la animación completa de apertura.
} // Termina la ayuda de apertura.

Future<void> _cerrarSesion(WidgetTester tester) async { // Pulsa la opción inferior del menú.
  final opcion = find.descendant(of: find.byType(Drawer), matching: find.text('Cerrar sesión')); // Localiza la acción de salida.
  await tester.ensureVisible(opcion); // Desplaza el menú si hay poco espacio disponible.
  await tester.tap(opcion); // Solicita volver al formulario de acceso.
  await tester.pumpAndSettle(); // Espera el cierre del menú y el regreso al login.
} // Termina la ayuda de cierre de sesión.

void main() { // Agrupa las comprobaciones funcionales del Taller 7.
  testWidgets('El login presenta dos TextField y oculta la contraseña', (tester) async { // Comprueba los controles pedidos.
    await tester.pumpWidget(const Taller7App()); // Inicia la aplicación en Login.
    expect(find.byType(LoginScreen), findsOneWidget); // Exige que el formulario sea la ruta inicial.
    expect(find.byType(TextField), findsNWidgets(2)); // Comprueba los dos campos solicitados.
    expect(tester.widget<TextField>(find.byKey(_usuario)).obscureText, isFalse); // Mantiene visible el usuario.
    expect(tester.widget<TextField>(find.byKey(_contrasena)).obscureText, isTrue); // Oculta la contraseña.
    expect(find.widgetWithText(ElevatedButton, 'Ingresar'), findsOneWidget); // Comprueba el tipo y nombre del botón.
    expect(tester.takeException(), isNull); // Descarta errores al construir el formulario.
  }); // Termina la comprobación inicial.

  testWidgets('Datos vacíos, incorrectos o modificados muestran SnackBar sin navegar', (tester) async { // Exige la pareja exacta de credenciales.
    await tester.pumpWidget(const Taller7App()); // Construye un login para los intentos inválidos.
    const intentos = <List<String>>[ // Define las parejas que deben rechazarse.
      ['', ''], // Comprueba los campos vacíos.
      ['usuario', 'incorrecta'], // Comprueba una contraseña errónea.
      ['otro', '1234'], // Comprueba un usuario erróneo.
      [' usuario', '1234'], // Comprueba que no se eliminan espacios del usuario.
      ['usuario', '1234 '], // Comprueba que no se eliminan espacios de la contraseña.
      ['USUARIO', '1234'], // Comprueba que la comparación distingue mayúsculas.
    ]; // Termina los datos de intentos inválidos.
    for (final intento in intentos) { // Recorre las parejas que se deben rechazar.
      await _enviar(tester, intento[0], intento[1]); // Envía las credenciales de este intento.
      expect(find.byType(SnackBar), findsOneWidget); // Exige el widget de aviso solicitado.
      expect(find.text('Usuario o contraseña incorrectos.'), findsOneWidget); // Comprueba el mensaje visible.
      expect(find.byType(LoginScreen), findsOneWidget); // Conserva el formulario como ruta activa.
      expect(find.byType(AplicacionScreen, skipOffstage: false), findsNothing); // Impide crear la ruta principal con datos inválidos.
      await tester.pump(const Duration(seconds: 5)); // Deja terminar el aviso antes del siguiente intento.
      await tester.pumpAndSettle(); // Completa la retirada del SnackBar.
    } // Termina los intentos inválidos.
    expect(tester.takeException(), isNull); // Descarta errores durante las validaciones.
  }); // Termina la comprobación del rechazo.

  testWidgets('usuario y 1234 abren Aplicación y push conserva el login', (tester) async { // Comprueba el ingreso y el historial de rutas.
    await tester.pumpWidget(const Taller7App()); // Arranca en el formulario inicial.
    await _enviar(tester, 'usuario', '1234'); // Envía las credenciales exactas del taller.
    expect(find.byType(AplicacionScreen), findsOneWidget); // Exige la pantalla principal activa.
    expect(find.text('Aplicación'), findsOneWidget); // Comprueba el título del AppBar.
    expect(find.text('¡Bienvenido a la aplicación!'), findsOneWidget); // Comprueba la bienvenida del cuerpo.
    expect(find.byType(LoginScreen), findsNothing); // El formulario deja de estar visible.
    expect(find.byType(LoginScreen, skipOffstage: false), findsOneWidget); // Comprueba que push conserva el login.
    final navegador = Navigator.of(tester.element(find.byType(AplicacionScreen))); // Obtiene el historial principal.
    expect(await navegador.maybePop(), isTrue); // Simula Atrás y exige que exista la ruta anterior.
    await tester.pumpAndSettle(); // Espera la transición de regreso.
    expect(find.byType(LoginScreen), findsOneWidget); // Recupera el formulario inicial.
    expect(tester.takeException(), isNull); // Descarta errores de navegación.
  }); // Termina la comprobación del ingreso correcto.

  testWidgets('El Drawer contiene cuatro ListTile con nombre e icono', (tester) async { // Comprueba el menú solicitado por la rúbrica.
    await tester.pumpWidget(const Taller7App()); // Construye el login de la sesión de prueba.
    await _enviar(tester, 'usuario', '1234'); // Accede a la pantalla principal.
    expect(find.byType(DrawerButton), findsOneWidget); // Exige el botón automático del menú.
    await tester.tap(find.byType(DrawerButton)); // Abre el Drawer con el botón visible del AppBar.
    await tester.pumpAndSettle(); // Espera la animación del menú.
    expect(_estructura(tester).isDrawerOpen, isTrue); // Comprueba que el botón abrió el Drawer.
    expect(find.descendant(of: find.byType(Drawer), matching: find.byType(ListTile)), findsNWidgets(4)); // Exige cuatro opciones.
    for (final nombre in ['Inicio', 'Perfil', 'Configuración', 'Cerrar sesión']) { // Recorre los cuatro nombres requeridos.
      final etiqueta = find.descendant(of: find.byType(Drawer), matching: find.text(nombre)); // Busca cada nombre en el menú.
      expect(etiqueta, findsOneWidget); // Exige la etiqueta exacta de cada opción.
      final opcion = find.ancestor(of: etiqueta, matching: find.byType(ListTile)); // Obtiene su ListTile.
      expect(tester.widget<ListTile>(opcion).leading, isA<Icon>()); // Comprueba que cada opción incluye un icono leading.
    } // Termina la comprobación de nombres e iconos.
    expect(tester.takeException(), isNull); // Descarta errores al abrir el menú.
  }); // Termina la comprobación del Drawer.

  testWidgets('Cerrar sesión devuelve al login y permite validar un nuevo intento', (tester) async { // Comprueba que la salida retira la ruta principal.
    await tester.pumpWidget(const Taller7App()); // Inicia un formulario nuevo.
    await _enviar(tester, 'usuario', '1234'); // Inicia una sesión válida.
    await _abrirMenu(tester); // Despliega las cuatro opciones del Drawer.
    await _cerrarSesion(tester); // Regresa mediante la opción del menú.
    expect(find.byType(LoginScreen), findsOneWidget); // Exige que vuelva a mostrarse el formulario.
    expect(find.byType(AplicacionScreen, skipOffstage: false), findsNothing); // Comprueba que Aplicación fue retirada.
    await _enviar(tester, 'usuario', 'mala'); // Reintenta con una contraseña incorrecta.
    expect(find.text('Usuario o contraseña incorrectos.'), findsOneWidget); // Comprueba que sigue funcionando la validación.
    expect(find.byType(AplicacionScreen), findsNothing); // Impide acceder sin validar otra vez.
    expect(tester.takeException(), isNull); // Descarta errores al salir y volver a intentar.
  }); // Termina la comprobación del cierre de sesión.

  testWidgets('El flujo funciona en 320 por 568 con texto al doble', (tester) async { // Detecta desbordamientos en pantallas pequeñas.
    tester.view.physicalSize = const Size(320, 568); // Simula un teléfono de espacio reducido.
    tester.view.devicePixelRatio = 1; // Expresa el tamaño en píxeles lógicos.
    tester.platformDispatcher.textScaleFactorTestValue = 2; // Duplica el texto para comprobar su adaptación.
    addTearDown(tester.view.resetPhysicalSize); // Restaura el tamaño al terminar.
    addTearDown(tester.view.resetDevicePixelRatio); // Restaura la densidad del dispositivo.
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue); // Restaura la escala del texto.
    await tester.pumpWidget(const Taller7App()); // Construye el login en la pantalla reducida.
    expect(tester.takeException(), isNull); // Comprueba que el formulario no desborda.
    await _enviar(tester, 'usuario', '1234'); // Comprueba que se alcanza y envía el botón.
    expect(tester.takeException(), isNull); // Comprueba que la bienvenida no desborda.
    await _abrirMenu(tester); // Abre el Drawer con las opciones ampliadas.
    expect(tester.takeException(), isNull); // Comprueba que el menú no provoca errores.
    await _cerrarSesion(tester); // Alcanza la última opción aunque necesite desplazamiento.
    expect(find.byType(LoginScreen), findsOneWidget); // Exige completar el recorrido hasta salir.
    expect(tester.takeException(), isNull); // Descarta errores al regresar al formulario.
  }); // Termina la comprobación de adaptación.
} // Termina el conjunto de pruebas de widgets.
