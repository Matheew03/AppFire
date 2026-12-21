import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Listarscreen extends StatelessWidget {
  const Listarscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: lista());
  }
}

//LEER DESDE FIREBASE
Future<List> leer() async {
  final snapshot = await FirebaseDatabase.instance.ref("dinosaurios/").get();

  if (!snapshot.exists) {
    return [];
  }

  return snapshot.children.map((dinosaurio) {
    final data = Map.from(dinosaurio.value as Map);

    return {
      'id': dinosaurio.key,
      'nombre': data['nombre'],
      'peso': data['peso'],
    };
  }).toList();
}

Widget lista() {
  return FutureBuilder(
    future: leer(),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;

        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final dinosaurio = data[index];

            return ListTile(
              title: Text(dinosaurio['nombre']),
              subtitle: Text(dinosaurio['peso'].toString()),
            );
          },
        );
      } else {
        return CircularProgressIndicator();
      }
    },
  );
}
