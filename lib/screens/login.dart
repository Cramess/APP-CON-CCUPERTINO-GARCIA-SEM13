import 'package:flutter/cupertino.dart';
import 'menu.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usuarioController = TextEditingController();
  final passwordController = TextEditingController();

  void iniciarSesion() {
    String usuario = usuarioController.text.trim();
    String password = passwordController.text.trim();

    if (usuario == "admin" && password == "1234") {
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(
          builder: (context) => const MenuScreen(),
        ),
      );
    } else {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text("Error"),
          content: const Text(
            "Usuario o contraseña incorrectos",
          ),
          actions: [
            CupertinoDialogAction(
              child: const Text("Aceptar"),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    usuarioController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
            ),
            child: Column(
              children: [
                const Icon(
                  CupertinoIcons.person_crop_circle_fill,
                  size: 120,
                  color: CupertinoColors.systemIndigo,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Bienvenido",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Inicia sesión para continuar",
                  style: TextStyle(
                    fontSize: 16,
                    color: CupertinoColors.systemGrey,
                  ),
                ),

                const SizedBox(height: 40),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      CupertinoTextField(
                        controller: usuarioController,
                        padding: const EdgeInsets.all(15),
                        placeholder: "Usuario",
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Icon(
                            CupertinoIcons.person_fill,
                            color:
                                CupertinoColors.systemGrey,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      CupertinoTextField(
                        controller: passwordController,
                        obscureText: true,
                        padding: const EdgeInsets.all(15),
                        placeholder: "Contraseña",
                        prefix: const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Icon(
                            CupertinoIcons.lock_fill,
                            color:
                                CupertinoColors.systemGrey,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      SizedBox(
                        width: double.infinity,
                        child: CupertinoButton.filled(
                          borderRadius:
                              BorderRadius.circular(12),
                          onPressed: iniciarSesion,
                          child: const Text(
                            "Ingresar",
                            style: TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius:
                        BorderRadius.circular(15),
                  ),
                  child: const Column(
                    children: [
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}