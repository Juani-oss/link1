import 'package:flutter/material.dart';

class WelcomScreen extends StatelessWidget {
  const WelcomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

        decoration: BoxDecoration(
          image: DecorationImage(image: NetworkImage("https://4kwallpapers.com/images/walls/thumbs_2t/26564.jpg"),
          fit:BoxFit.cover
          )
        ), // BoxDecoration

        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilledButton(
                onPressed: () => Navigator.pushNamed(context, "/login"),
                child: Text("Login")), // FilledButton

              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/registro"),
                child: Text("Registro")), // ElevatedButton
            ],
          ), // Column
        ), // Center
      ), // Container
    ); // Scaffold
  }
}
