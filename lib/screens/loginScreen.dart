import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: formulario());
  }
}

Widget formulario() {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();

  return Column(
    children: [
      TextField(controller: correo),
      TextField(controller: contrasenia),

      FilledButton(onPressed: () {}, child: Text("Login")),
    ],
  );
}
