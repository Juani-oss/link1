import 'package:app_11/screens/WelcomScreen.dart';
import 'package:app_11/screens/LoginScreen.dart';
import 'package:app_11/screens/RegistroScreen.dart';
import 'package:app_11/screens/LeerScreen.dart';
import 'package:app_11/screens/GuardarScreen.dart';
import 'package:app_11/screens/DetalleScreen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:app_11/firebase_options.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(

      theme: ThemeData.dark(),

      initialRoute: "/",
     routes: {
      "/": (context)=>WelcomScreen(),
      "/login": (context)=>Loginscreen(),
      "/registro": (context)=>RegistroScreen(),
      "/leer": (context)=>Leerscreen(),
      "/guardar": (context)=>Guardarscreen(),
      "/detalle": (context)=>DetalleScreen(),
     } ,
    );
  }
}
