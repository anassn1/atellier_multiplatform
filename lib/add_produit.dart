import 'package:flutter/material.dart';
import 'produit.dart';

class AddProduit extends StatefulWidget {
  final Function(Produit) onAdd;

  const AddProduit({super.key, required this.onAdd});

  @override
  State<AddProduit> createState() => _AddProduitState();
}

class _AddProduitState extends State<AddProduit> {
  final _libelleController = TextEditingController();
  final _descrController = TextEditingController();
  final _prixController = TextEditingController();
  final _photoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ajouter un produit'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: _libelleController, decoration: const InputDecoration(labelText: 'Libellé')),
            TextField(controller: _descrController, decoration: const InputDecoration(labelText: 'Description')),
            TextField(controller: _prixController, decoration: const InputDecoration(labelText: 'Prix'), keyboardType: TextInputType.number),
            TextField(controller: _photoController, decoration: const InputDecoration(labelText: 'Chemin de photo')),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () {
            final prod = Produit(
              libelle: _libelleController.text.trim(),
              description: _descrController.text.trim(),
              prix: double.tryParse(_prixController.text.trim()) ?? 0.0,
              photo: _photoController.text.trim(), // Par défaut assets/no_image.png si vide
            );
            widget.onAdd(prod);
            Navigator.pop(context);
          },
          child: const Text('Ajouter'),
        ),
      ],
    );
  }
}
