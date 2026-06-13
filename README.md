# sem13

Aplicación simple desarrollada con Flutter.

## Qué se usó

- Flutter SDK
- Dart 3
- Widgets de estilo `Cupertino`
- `cupertino_icons` para iconos
- `flutter_test` y `flutter_lints` en dev_dependencies

## Estructura principal

- `lib/main.dart`: punto de entrada de la aplicación
- `lib/screens/login.dart`: pantalla de inicio de sesión
- `lib/screens/formulario.dart`: formulario de productos con creación, edición y eliminación
- `lib/screens/menu.dart`: menú principal tras el login
- `lib/screens/perfil.dart`: pantalla de perfil

## Funcionamiento básico

- La app inicia con un `CupertinoApp`.
- `LoginScreen` permite ingresar con usuario `admin` y contraseña `1234`.
- Al iniciar sesión, navega a la pantalla de menú.
- `FormularioProductoScreen` maneja productos con diálogos `Cupertino` para agregar, editar y eliminar.

## Dependencias

- `flutter`
- `cupertino_icons: ^1.0.8`

## Uso

1. Abrir el proyecto en Flutter.
2. Ejecutar `flutter pub get`.
3. Ejecutar la app en un emulador o dispositivo.
