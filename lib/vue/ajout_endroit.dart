
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/endroits_provider.dart';
import '../widgets/image_prise.dart';
import '../widgets/localisation_prise.dart';

class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();

  File? _image;
  double? _latitude;
  double? _longitude;
  String? _adresse;

  bool _enregistrement = false;

  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  // Récupération de la photo depuis le widget ImagePrise.
  void _definirImage(File image) {
    setState(() {
      _image = image;
    });
  }

  // Récupération des coordonnées GPS et de l'adresse.
  void _definirLocalisation(
    double latitude,
    double longitude,
    String adresse,
  ) {
    setState(() {
      _latitude = latitude;
      _longitude = longitude;
      _adresse = adresse;
    });
  }

  // Enregistrement de l'endroit dans le contrôleur.
  void _enregistrerEndroit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez prendre une photo.'),
        ),
      );
      return;
    }

    setState(() {
      _enregistrement = true;
    });

    try {
      ref.read(endroitsProvider.notifier).ajouterEndroit(
            nom: _nomController.text.trim(),
            image: _image!,
            latitude: _latitude,
            longitude: _longitude,
            adresse: _adresse,
          );

      Navigator.pop(context);
    } catch (e) {
      setState(() {
        _enregistrement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erreur lors de l’enregistrement : $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un endroit'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Informations de l’endroit',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Nom de l'endroit.
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom de l’endroit',
                  hintText: 'Exemple : Plage de Libanona',
                  prefixIcon: Icon(Icons.place),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez saisir le nom de l’endroit.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Capture de la photo.
              const Text(
                'Photo de l’endroit',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 10),

              ImagePrise(
                onPhotoSelectionnee: _definirImage,
              ),

              const SizedBox(height: 25),

              // Acquisition de la position GPS.
              const Text(
                'Localisation GPS',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 10),

              LocalisationPrise(
                onLocalisationSelectionnee: _definirLocalisation,
              ),

              const SizedBox(height: 30),

              // Bouton d'enregistrement.
              ElevatedButton.icon(
                onPressed: _enregistrement
                    ? null
                    : _enregistrerEndroit,
                icon: _enregistrement
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(
                  _enregistrement
                      ? 'Enregistrement...'
                      : 'Enregistrer l’endroit',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

