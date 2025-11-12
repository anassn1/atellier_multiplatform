import 'package:flutter/material.dart';
import 'produit.dart';

class ProduitDetails extends StatelessWidget {
  final Produit produit;

  const ProduitDetails({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produit.libelle)),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                produit.photo.isNotEmpty ? produit.photo : 'assets/default_image.jpeg',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/default_image.jpeg',
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text('Libellé: ${produit.libelle}', style: const TextStyle(fontSize: 18)),
            Text('Description: ${produit.description}', style: const TextStyle(fontSize: 16)),
            Text('Prix: ${produit.prix} MAD', style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
