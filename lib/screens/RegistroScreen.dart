import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
      body: Center(child: SizedBox(
        width: 300,
        child: formulario(context)),), // SizedBox // Center
    ); // Scaffold
  }
}

Widget formulario(context){
  TextEditingController correo = TextEditingController();
  TextEditingController contrasena = TextEditingController();
  TextEditingController nick = TextEditingController();
  return (
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        TextField(
          controller: correo,
          decoration: InputDecoration(labelText: "CORREO"),
        ),
        TextField(
          controller: contrasena,
          obscureText: true,
          decoration: InputDecoration(labelText: "CONTRASEÑA"),
        ),
        TextField(
          controller: nick,
          decoration: InputDecoration(labelText: "NICK"),
        ),
        ElevatedButton.icon(
        onPressed: ()=>registro(context, correo, contrasena), 
        label: Text("Registro"),
        icon: Image.asset("assets/icons/registro.png", width: 30,),
        ),
        

      ],) // Column
  );
}

Future<void> registro(context, correo, contrasena) async {
  try {
  final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: correo.text,
    password: contrasena.text,
  );

  Navigator.pushNamed(context, "/guardar");
} on FirebaseAuthException catch (e) {
  if (e.code == 'weak-password') {
   
    showDialog(context: context, builder:(context) =>
    AlertDialog(
      title: Text(e.code),
      content: Text(e.message.toString()),
    )
    );

  } else if (e.code == 'email-already-in-use') {
    showDialog(context: context, builder:(context) =>
    AlertDialog(
      title: Text(e.code),
      content: Text(e.message.toString()),
    )
    );
  }
} catch (e) {
  print(e);
}
}