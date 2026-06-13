import 'package:flutter/cupertino.dart';
import 'perfil.dart';
import 'formulario.dart';
import 'login.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        activeColor: CupertinoColors.systemPurple,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_fill),
            label: 'Perfil',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.cube_box_fill),
            label: 'Productos',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.square_arrow_right),
            label: 'Salir',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return const InicioScreen();
          case 1:
            return const PerfilScreen();
          case 2:
            return const FormularioProductoScreen();
          case 3:
            return const SalirScreen();
          default:
            return const InicioScreen();
        }
      },
    );
  }
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Inicio'),
      ),
      child: Center(
        child: Text(
          'Bienvenido al sistema',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

class SalirScreen extends StatelessWidget {
  const SalirScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cerrar Sesión'),
      ),
      child: Center(
        child: CupertinoButton.filled(
          child: const Text('Cerrar Sesión'),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              CupertinoPageRoute(
                builder: (_) => const LoginScreen(),
              ),
              (route) => false,
            );
          },
        ),
      ),
    );
  }
}