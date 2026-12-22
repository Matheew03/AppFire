import 'package:app_fire/screens/guardarScreen.dart';
import 'package:app_fire/screens/listarScreen.dart';
import 'package:app_fire/screens/loginScreen.dart';
import 'package:app_fire/screens/registroScreen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
   await Supabase.initialize(
    url: 'https://iqqhvlggwewtydujuwhc.supabase.co',
    publishableKey: 'sb_publishable_ae8s1phJhaD2KXTjLYtTww_1hn2sYSt',
  );
  runApp(AppFire());
}

// Get a reference your Supabase client
final supabase = Supabase.instance.client;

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
