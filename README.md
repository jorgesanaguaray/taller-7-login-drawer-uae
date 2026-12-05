# Taller 7 - Semana 7

**Login con validación y menú de navegación (Drawer) en Flutter.**

Universidad Agraria del Ecuador · Carrera de Ciencias de la Computación, modalidad en línea.
Lenguaje de Programación 5 · Sexto semestre · Ing. Bryan Vélez MSc.

## Grupo 6 · Paralelo 6SB

1. Luna Peñafiel Romina
2. Pérez Abad Evelyn
3. Saa Chichande Solange
4. Sanaguaray Gusqui Jorge
5. Solís Calderón Dayanna

## Funcionamiento

La app comienza en **Login** y solicita un usuario y una contraseña. Cada campo utiliza un `TextEditingController`; la contraseña se oculta mediante `obscureText: true`.

Las credenciales de la práctica son:

| Campo | Valor correcto |
| --- | --- |
| Usuario | `usuario` |
| Contraseña | `1234` |

La comparación con `if` exige esos valores exactos, distingue mayúsculas y conserva los espacios escritos. Un campo vacío, otra combinación o espacios adicionales muestran el `SnackBar` **Usuario o contraseña incorrectos.** y mantienen el login abierto.

Si ambos valores son correctos, `Navigator.push` abre **Aplicación**. La pantalla presenta el mensaje **¡Bienvenido a la aplicación!** y un `AppBar` con el botón de menú. Al abrir el `Drawer`, aparecen cuatro opciones con su respectivo icono: **Inicio**, **Perfil**, **Configuración** y **Cerrar sesión**.

Inicio, Perfil y Configuración se presentan como opciones del menú; sus pantallas no forman parte de este taller. **Cerrar sesión** cierra el Drawer, regresa al login y limpia los campos. El botón Atrás también permite regresar porque el login permanece en el historial de navegación.

## Estructura del proyecto

```text
lib/
├── main.dart                    # Arranque y tema de la aplicación.
└── diseno/
    ├── login.dart               # Campos, validación y Navigator.push.
    └── aplicacion.dart          # Bienvenida, AppBar y Drawer.
test/
└── widget_test.dart             # Pruebas del formulario y la navegación.
integration_test/
└── login_test.dart              # Recorrido de la app en Android.
test_driver/
└── integration_test.dart        # Guarda las capturas del recorrido.
docs/
└── capturas/                    # Evidencias de ejecución.
android/                        # Configuración de la plataforma Android.
web/                            # Configuración de la plataforma web.
```

Las pantallas están separadas en `lib/diseno/login.dart` y `lib/diseno/aplicacion.dart`. El código Dart de la aplicación y de las pruebas incluye comentarios en español en cada línea de código no vacía, incluidos los cierres de bloques.

## Requisitos del taller

| Requisito del enunciado | Implementación |
| --- | --- |
| Proyecto creado con `flutter create` | Proyecto independiente para Android y web. |
| Login dentro de un `Scaffold` | `lib/diseno/login.dart`. |
| Dos `TextField` y dos `TextEditingController` | Campos Usuario y Contraseña. |
| Contraseña con `obscureText: true` | Campo Contraseña del login. |
| `ElevatedButton` llamado Ingresar | Envío del formulario. |
| Validar `usuario` / `1234` con un `if` | Comparación exacta de ambas credenciales. |
| `SnackBar` cuando los datos son incorrectos | Mensaje de error sin abrir la aplicación. |
| Navegación correcta con `Navigator.push` | Apertura de `AplicacionScreen`. |
| `AppBar` titulado Aplicación y propiedad `drawer:` | `lib/diseno/aplicacion.dart`. |
| Cuatro `ListTile` con `leading:` y `title:` | Inicio, Perfil, Configuración y Cerrar sesión. |
| Texto de bienvenida en el `body` | ¡Bienvenido a la aplicación! |
| Identificación del grupo y código comentado | Grupo 6 y comentarios en las fuentes Dart. |

## Abrir y ejecutar

Preparado con **Flutter 3.47.7 y Dart 3.13.5**. Se requiere Flutter en el `PATH`, Android Studio con los complementos Flutter y Dart, un SDK Android y un emulador o teléfono con depuración USB.

```sh
git clone https://github.com/jorgesanaguaray/taller-7-login-drawer-uae.git
cd taller-7-login-drawer-uae
flutter pub get
flutter devices
flutter run -d ID_DEL_DISPOSITIVO
```

Sustituye `ID_DEL_DISPOSITIVO` por el identificador que muestre `flutter devices`. Abre en Android Studio la carpeta que contiene `pubspec.yaml`. Para ejecutar en un navegador, utiliza `flutter run -d chrome`.

## Comprobación manual

1. Pulsa Ingresar con los campos vacíos: aparece el mensaje de error y no se abre Aplicación.
2. Escribe `usuario` y una contraseña incorrecta: comprueba el mismo rechazo.
3. Escribe `usuario` y `1234`: se abre Aplicación con el mensaje de bienvenida.
4. Pulsa el botón de menú del AppBar: aparecen las cuatro opciones y sus iconos.
5. Pulsa Cerrar sesión: regresa al login con los campos vacíos.
6. Inicia sesión otra vez y usa Atrás: regresa al login.

## Pruebas y capturas

Ejecuta el análisis estático y las pruebas de widgets desde la raíz del proyecto:

```sh
flutter analyze --fatal-infos --fatal-warnings
flutter test
```

Para ejecutar el recorrido de integración en un emulador Android y guardar sus capturas:

```sh
flutter drive -d emulator-5554 --driver=test_driver/integration_test.dart --target=integration_test/login_test.dart
```

Reemplaza `emulator-5554` si tu dispositivo tiene otro identificador. El recorrido comprueba las credenciales, la navegación, el menú y el cierre de sesión. Las capturas se guardan en `docs/capturas/`.

| Login | Credenciales incorrectas |
| --- | --- |
| <img src="docs/capturas/login.png" width="230" alt="Pantalla Login con Usuario, Contraseña e Ingresar"> | <img src="docs/capturas/error.png" width="230" alt="SnackBar que informa que las credenciales son incorrectas"> |

| Aplicación | Menú lateral |
| --- | --- |
| <img src="docs/capturas/aplicacion.png" width="230" alt="Aplicación con botón de menú y bienvenida"> | <img src="docs/capturas/menu.png" width="230" alt="Drawer con Inicio, Perfil, Configuración y Cerrar sesión"> |

## Verificación realizada

Comprobado el **5 de diciembre de 2026** con Flutter **3.47.7** y Dart **3.13.5**:

- `flutter analyze --no-pub`: sin incidencias.
- `flutter test --no-pub`: **6 pruebas aprobadas**, incluidos intentos inválidos, credenciales exactas, navegación, cuatro opciones con iconos, cierre de sesión y pantalla de 320 × 568 con texto al doble.
- `flutter drive -d emulator-5554 --driver=test_driver/integration_test.dart --target=integration_test/login_test.dart --no-pub`: compilación del APK y recorrido Android aprobados.
- Ejecución en el emulador **Pixel 5**, Android **17 (API 37)**, resolución **1080 × 2340**.
- Las cuatro capturas de este documento proceden de esa ejecución y se revisaron visualmente.
- Los **6 archivos Dart** de la aplicación y las pruebas tienen comentario en cada línea de código no vacía.

## Entrega en Moodle

Repositorio del **Grupo 6**: [taller-7-login-drawer-uae](https://github.com/jorgesanaguaray/taller-7-login-drawer-uae).

Entrega el enlace del repositorio en la actividad **Taller 7** del aula virtual. El repositorio contiene el código completo y las instrucciones de ejecución. En GitHub, **Code → Download ZIP** permite descargar el proyecto. Se excluyen las carpetas generadas, las cachés y las rutas locales del equipo; Flutter las reconstruye al obtener las dependencias y ejecutar la app.
