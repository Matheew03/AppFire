import 'package:flutter/material.dart';

class Guardarscreen extends StatelessWidget {
  const Guardarscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: formulario2());
  }
}

Widget formulario2() {
  TextEditingController id = TextEditingController();
  TextEditingController nombre = TextEditingController();
  TextEditingController peso = TextEditingController();

  return Column(
    children: [
      TextField(controller: id),
      TextField(controller: nombre),
      TextField(controller: peso),

      ElevatedButton(onPressed: () {}, child: Text("Guardar")),
    ],
  );
}
