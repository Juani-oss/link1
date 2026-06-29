import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Guardarscreen extends StatelessWidget {
  const Guardarscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center( child: Container(
        width: 350,
        child: formulario(context)),),
    ); // Scaffold
  }
}

Widget formulario(BuildContext context){
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController precio = TextEditingController();

  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [

      TextField(
        controller: placa,
        decoration: InputDecoration(labelText: "Placa"),
      ),

      TextField(
        controller: marca,
        decoration: InputDecoration(labelText: "Marca"),
      ),

      TextField(
        controller: precio,
        decoration: InputDecoration(labelText: "Precio"),
        keyboardType: TextInputType.number,
      ),

      FilledButton(onPressed: () => guardar(placa, marca, precio), child: Text("Guardar")),

      ElevatedButton(onPressed: () => Navigator.pushNamed(context, "/leer"), child: Text("Leer")),
    ],
  ); // Column
}

Future<void> guardar(TextEditingController placa, TextEditingController marca, TextEditingController precio) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref("autos/${placa.text}");

  await ref.set({
    "marca": marca.text,
    "precio": double.parse(precio.text),
  });
}
