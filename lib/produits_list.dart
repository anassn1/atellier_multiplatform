import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

class Produit {
  String nom;
  bool isSelected;

  Produit({required this.nom, this.isSelected = false});
}

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  List<Produit> produits = [
    Produit(nom: 'Produit A'),
    Produit(nom: 'Produit B'),
    Produit(nom: 'Produit C'),
  ];

  void addProduit(String nomProduit) {
    setState(() {
      produits.add(Produit(nom: nomProduit));
    });
  }

  void delProduit(int index) {
    setState(() {
      produits.removeAt(index);
    });
  }

  void toggleSelected(int index, bool? value) {
    setState(() {
      produits[index].isSelected = value ?? false;
    });
  }

  void removeSelected() {
    setState(() {
      produits.removeWhere((prod) => prod.isSelected);
    });
  }

  void showAddProduitDialog() {
    showDialog(
      context: context,
      builder: (context) => AddProduit(onAdd: addProduit),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des produits'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: removeSelected,
            tooltip: 'Supprimer sélection',
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: showAddProduitDialog,
            tooltip: 'Ajouter produit',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          final produit = produits[index];
          return ProduitBox(
            key: ValueKey(produit.nom),
            nomProduit: produit.nom,
            selProduit: produit.isSelected,
            onChanged: (value) => toggleSelected(index, value),
            delProduit: () => delProduit(index),
          );
        },
      ),
    );
  }
}
