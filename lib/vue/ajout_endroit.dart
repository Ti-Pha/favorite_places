import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favorite_places/providers/endroits_utilisateurs.dart';
import 'package:favorite_places/widgets/image_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionne;

  void _enregistreEndroit() {
    final nomSaisi = _nomController.text;

    if (nomSaisi.isEmpty) {
      return;
    }

    ref
        .read(endroitsProvider.notifier)
        .ajoutEndroit(nomSaisi, _imageSelectionne);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajout d\'un nouveau endroit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom d\'endroit'),
            ),
            const SizedBox(height: 20),
            ImagePrise(
              onPhotoSelectionne: (image) {
                setState(() {
                  _imageSelectionne = image;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _enregistreEndroit,
              icon: const Icon(Icons.add),
              label: const Text('Enregistrer l\'endroit'),
            ),
          ],
        ),
      ),
    );
  }
}
