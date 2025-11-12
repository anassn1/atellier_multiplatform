import 'package:flutter/material.dart';
import 'produit.dart';

class ProduitBox extends StatelessWidget {
  final Produit produit;

  const ProduitBox({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: ListTile(
        leading: Image.asset(
          produit.photo.isNotEmpty ? produit.photo : 'assets/default_image.jpeg',
          width: 50,
          height: 50,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/default_image.jpeg',
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            );
          },
        ),
        title: Text(produit.libelle),
        subtitle: Text('${produit.prix} MAD'),
      ),
    );
  }
}
