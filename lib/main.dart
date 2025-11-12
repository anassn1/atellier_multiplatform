import 'package:flutter/material.dart';
import 'produits_list.dart'; // Assure-toi que le nom du fichier et de la classe sont corrects

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produits App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProduitsList(), // <- Vérifie que ProduitsList existe bien !
    );
  }
}
