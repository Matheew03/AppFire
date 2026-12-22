import 'package:app_fire/main.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: formulario(context));
  }
}

Widget formulario(BuildContext context) {
  TextEditingController correo = TextEditingController();
  TextEditingController contrasenia = TextEditingController();

  return Column(
    children: [
      TextField(controller: correo),
      TextField(controller: contrasenia),

      FilledButton(
        onPressed: () => login(correo.text, contrasenia.text, context),
        child: Text("Login"),
      ),
    ],
  );
}

Future<void> login(correo, contrasenia, context) async {
  final AuthResponse res = await supabase.auth.signInWithPassword(
    email: correo,
    password: contrasenia,
  );
  print("aaaaaaaaaaaaaa");
  Navigator.pushNamed(context, "/guardar");
  final Session? session = res.session;
  final User? user = res.user;
}
