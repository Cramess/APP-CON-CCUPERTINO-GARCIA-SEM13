import 'package:flutter/cupertino.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Perfil'),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.person_crop_circle_fill,
              size: 100,
            ),
            SizedBox(height: 15),
            Text(
              'Administrador',
              style: TextStyle(fontSize: 24),
            ),
            Text('admin@empresa.com'),
          ],
        ),
      ),
    );
  }
}