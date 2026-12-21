import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/listarScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:app_fire/screens/registroScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/guardar',

      routes: {
        '/': (context) => Loginscreen(),
        '/registro': (context) => Registroscreen(),
        '/guardar': (context) => Guardarscreen(),
        'leer': (context) => Listarscreen(),
      },
    );
  }
}
