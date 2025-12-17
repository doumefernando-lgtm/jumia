import 'package:flutter/material.dart';
import 'package:jumia/pages/acceuil.dart';
import 'package:jumia/pages/categories.dart';
import 'package:jumia/pages/compte.dart';
import 'package:jumia/pages/favoris.dart';
import 'package:jumia/pages/panier.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;
  actualiser(int Index) {
    setState(() {
      currentIndex = Index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.grey[200]),
      home: Scaffold(
        body: [
          HomePage(),
          Categories(),
          Panier(),
          Favoris(),
          Compte(),
        ][currentIndex],

        // Bouttom de navigation Bas
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          selectedItemColor: Colors.orange, // 🔥 icône sélectionnée
          unselectedItemColor: Colors.grey,
          onTap: (Index) => {actualiser(Index)},
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Acceuil"),

            BottomNavigationBarItem(
              icon: Icon(Icons.category),
              label: "Catégories",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_basket),
              label: "Panier",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: "Favoris",
            ),

            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Compte"),
          ],
        ),
      ),
    );
  }
}
