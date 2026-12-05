import 'package:flutter/material.dart'; // Permite localizar campos y controlar el foco del teclado.
import 'package:flutter_test/flutter_test.dart'; // Proporciona las comprobaciones del recorrido.
import 'package:integration_test/integration_test.dart'; // Ejecuta el flujo dentro de Android y captura imágenes.
import 'package:taller_7_login_drawer_uae/main.dart' as app; // Inicia la aplicación real.
import 'package:taller_7_login_drawer_uae/diseno/login.dart'; // Identifica el formulario inicial.
import 'package:taller_7_login_drawer_uae/diseno/aplicacion.dart'; // Identifica la pantalla del Drawer.

Future<void> _enviar(WidgetTester tester, String usuario, String contrasena) async { // Completa y envía un intento en Android.
  await tester.enterText(find.byKey(const Key('usuario')), usuario); // Escribe el usuario de este intento.
  await tester.enterText(find.byKey(const Key('contrasena')), contrasena); // Completa la contraseña correspondiente.
  FocusManager.instance.primaryFocus?.unfocus(); // Cierra el teclado Android antes de enviar.
  await tester.pumpAndSettle(); // Espera que termine de ocultarse el teclado real.
  await tester.ensureVisible(find.text('Ingresar')); // Hace visible el botón del formulario.
  await tester.tap(find.text('Ingresar')); // Ejecuta la validación de las credenciales.
  await tester.pumpAndSettle(); // Espera la reacción y cualquier cambio de ruta.
} // Termina la ayuda de envío.

void main() { // Define el recorrido del Taller 7 sobre Android.
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // Conecta el emulador y las capturas con las pruebas.
  testWidgets('Login validado, Aplicación, Drawer y cierre de sesión', (tester) async { // Recorre los requisitos del taller en Android.
    app.main(); // Ejecuta el punto de entrada de la aplicación entregada.
    await tester.pumpAndSettle(); // Espera que se dibuje el formulario inicial.
    await binding.convertFlutterSurfaceToImage(); // Prepara la superficie de Flutter para las capturas Android.
    await tester.pumpAndSettle(); // Dibuja la superficie preparada antes de capturar.
    expect(find.byType(LoginScreen), findsOneWidget); // Exige que la aplicación comience en Login.
    expect(find.byType(TextField), findsNWidgets(2)); // Comprueba los dos campos solicitados.
    expect(tester.widget<TextField>(find.byKey(const Key('contrasena'))).obscureText, isTrue); // Comprueba que la contraseña está oculta.
    await binding.takeScreenshot('login'); // Guarda el formulario inicial como evidencia.

    await _enviar(tester, 'usuario', 'incorrecta'); // Prueba una contraseña incorrecta en el emulador.
    expect(find.byType(SnackBar), findsOneWidget); // Exige que el error utilice el widget solicitado.
    expect(find.text('Usuario o contraseña incorrectos.'), findsOneWidget); // Comprueba el mensaje de error.
    expect(find.byType(AplicacionScreen, skipOffstage: false), findsNothing); // Impide acceder a la ruta principal.
    await binding.takeScreenshot('error'); // Guarda la evidencia del acceso rechazado.
    await tester.pump(const Duration(seconds: 5)); // Permite que desaparezca el aviso antes del ingreso válido.
    await tester.pumpAndSettle(); // Completa la retirada del SnackBar.

    await _enviar(tester, 'usuario', '1234'); // Envía las credenciales exactas del enunciado.
    expect(find.byType(AplicacionScreen), findsOneWidget); // Comprueba que se abrió la ruta principal.
    expect(find.text('Aplicación'), findsOneWidget); // Comprueba el título exacto del AppBar.
    expect(find.text('¡Bienvenido a la aplicación!'), findsOneWidget); // Comprueba la bienvenida del cuerpo.
    expect(find.byType(LoginScreen, skipOffstage: false), findsOneWidget); // Confirma que push conserva el login.
    expect(find.byType(DrawerButton), findsOneWidget); // Exige el botón automático del menú.
    await binding.takeScreenshot('aplicacion'); // Guarda la pantalla principal con el menú cerrado.

    await tester.tap(find.byType(DrawerButton)); // Abre el menú con el botón visible del AppBar.
    await tester.pumpAndSettle(); // Espera que termine la animación de apertura.
    expect(find.descendant(of: find.byType(Drawer), matching: find.byType(ListTile)), findsNWidgets(4)); // Comprueba las cuatro opciones.
    for (final nombre in ['Inicio', 'Perfil', 'Configuración', 'Cerrar sesión']) { // Recorre los nombres requeridos.
      final etiqueta = find.descendant(of: find.byType(Drawer), matching: find.text(nombre)); // Busca la etiqueta dentro del menú.
      expect(etiqueta, findsOneWidget); // Exige que la opción esté presente.
      final opcion = find.ancestor(of: etiqueta, matching: find.byType(ListTile)); // Obtiene el control de esa opción.
      expect(tester.widget<ListTile>(opcion).leading, isA<Icon>()); // Comprueba que contiene un icono leading.
    } // Termina la comprobación de nombres e iconos.
    await binding.takeScreenshot('menu'); // Guarda el Drawer abierto con las cuatro entradas.

    final salir = find.descendant(of: find.byType(Drawer), matching: find.text('Cerrar sesión')); // Localiza la opción de salida.
    await tester.ensureVisible(salir); // Hace accesible la última opción del menú.
    await tester.tap(salir); // Solicita cerrar la sesión desde el Drawer.
    await tester.pumpAndSettle(); // Espera el cierre del menú y el regreso al login.
    expect(find.byType(LoginScreen), findsOneWidget); // Comprueba que volvió a mostrarse el formulario.
    expect(find.byType(AplicacionScreen, skipOffstage: false), findsNothing); // Comprueba que se retiró la ruta principal.
    expect(tester.takeException(), isNull); // Descarta errores durante todo el recorrido Android.
  }, timeout: const Timeout(Duration(minutes: 3))); // Permite completar el flujo y guardar las cuatro capturas.
} // Termina la prueba de integración.
