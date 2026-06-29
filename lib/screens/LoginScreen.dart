import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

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

  return (
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        TextField(
          controller: correo,
        ),
        TextField(
          controller: contrasena,
          obscureText: true,
        ),

        ElevatedButton.icon(
        onPressed: ()=>login(context, correo, contrasena),
        label: Text("Login"),
        icon: Icon(Icons.login),
        ),
        

      ],) // Column
  );
}

Future<void> login(context, correo, contrasena) async {
  try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: correo.text,
    password: contrasena.text
  );

  Navigator.pushNamed(context, "/guardar");
} on FirebaseAuthException catch (e) {
  if (e.code == 'user-not-found') {
    print('No user found for that email.');
  } else if (e.code == 'wrong-password') {
    print('Wrong password provided for that user.');
  }
}
}