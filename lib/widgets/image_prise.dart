import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// VIEW : widget responsable de la capture et de l'aperçu photo.
class ImagePrise extends StatefulWidget {
  // Callback permettant de transmettre la photo au parent.
  final void Function(File image) onPhotoSelectionnee;

  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  // Instance du sélecteur d'image.
  final ImagePicker _imagePicker = ImagePicker();

  // Photo sélectionnée par l'utilisateur.
  File? _photoSelectionnee;

  // Indique si la caméra est en cours d'ouverture.
  bool _chargement = false;

  // Méthode permettant de prendre une photo.
  Future<void> _prendrePhoto() async {
    if (_chargement) return;

    setState(() {
      _chargement = true;
    });

    try {
      // Ouverture de la caméra.
      final XFile? photo = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1600,
      );

      // L'utilisateur a annulé la capture.
      if (photo == null) return;

      // Conversion de XFile en File.
      final File image = File(photo.path);

      if (!mounted) return;

      setState(() {
        _photoSelectionnee = image;
      });

      // Transmission de la photo au widget parent.
      widget.onPhotoSelectionnee(image);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impossible de prendre la photo : $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _chargement = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Aucun aperçu disponible : afficher le bouton caméra.
    if (_photoSelectionnee == null) {
      return Center(
        child: TextButton.icon(
          onPressed: _chargement ? null : _prendrePhoto,
          icon: _chargement
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.camera_alt),
          label: Text(
            _chargement ? 'Ouverture de la caméra...' : 'Prendre une photo',
          ),
        ),
      );
    }

    // Une photo existe : afficher son aperçu.
    return GestureDetector(
      onTap: _prendrePhoto,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Image capturée.
            Image.file(
              _photoSelectionnee!,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),

            // Indication permettant de reprendre la photo.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              color: Colors.black54,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.camera_alt, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Appuyer pour reprendre la photo',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
