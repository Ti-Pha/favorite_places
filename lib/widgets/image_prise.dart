import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePrise extends StatefulWidget {
  const ImagePrise({super.key, required this.onPhotoSelectionne});

  final void Function(File image) onPhotoSelectionne;

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionne;

  Future<void> _prendrePhoto() async {
    final imagePicker = ImagePicker();
    final photoPrise = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );

    if (photoPrise == null) return;

    setState(() {
      _photoSelectionne = File(photoPrise.path);
    });

    widget.onPhotoSelectionne(_photoSelectionne!);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_photoSelectionne != null)
          GestureDetector(
            onTap: _prendrePhoto,
            child: Image.file(
              _photoSelectionne!,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
          )
        else
          TextButton.icon(
            onPressed: _prendrePhoto,
            icon: const Icon(Icons.camera),
            label: const Text('Prendre photo'),
          ),
      ],
    );
  }
}
