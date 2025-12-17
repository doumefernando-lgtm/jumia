import 'package:flutter/material.dart';

class Compte extends StatefulWidget {
  const Compte({super.key});

  @override
  State<Compte> createState() => _CompteState();
}

class _CompteState extends State<Compte> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Compte"), backgroundColor: Colors.amber),
      body: Column(
        children: [
          Center(child: Text("Votre Compte")),

          ElevatedButton(onPressed: () {}, child: Text("Cliquez ici")),
        ],
      ),
    );
  }
}
