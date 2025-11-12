import 'package:flutter/material.dart';

class AddProduit extends StatelessWidget {
  final Function(String) onAdd;

  AddProduit({super.key, required this.onAdd});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un produit'),
      content: TextField(
        controller: _controller,
        decoration: const InputDecoration(hintText: 'Nom du produit'),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            final nomProduit = _controller.text.trim();
            if (nomProduit.isNotEmpty) {
              onAdd(nomProduit);
              Navigator.pop(context);
            }
          },
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}
