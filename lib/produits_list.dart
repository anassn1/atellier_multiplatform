import 'package:flutter/material.dart';
import 'produit.dart';
import 'produit_box.dart';
import 'add_produit.dart';
import 'produit_details.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
 List<Produit> produits = [
  Produit(
    libelle: 'Produit A',
    description: 'Description A',
    prix: 10.0,
    photo: 'assets/prod_a.jpeg',
  ),
  Produit(
    libelle: 'Produit B',
    description: 'Description B',
    prix: 23.5,
    photo: 'assets/prod_b.jpeg',
  ),
];


  void addProduit(Produit produit) {
    setState(() {
      produits.add(produit);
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
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProduitDetails(produit: produit),
                ),
              );
            },
            child: ProduitBox(produit: produit),
          );
        },
      ),
    );
  }
}
