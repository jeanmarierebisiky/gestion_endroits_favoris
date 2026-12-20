import 'dart:io';

import 'package:uuid/uuid.dart';

// Instance globale pour générer des identifiants uniques.
const uuid = Uuid();

// MODEL : représente un endroit favori.
class Endroit {
  // Identifiant unique.
  final String id;

  // Nom de l'endroit.
  final String nom;

  // Photo de l'endroit.
  final File image;

  // Coordonnées géographiques facultatives.
  final double? latitude;
  final double? longitude;

  // Adresse géographique facultative.
  final String? adresse;

  // Constructeur avec génération automatique de l'UUID.
  Endroit({
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
  }) : id = uuid.v4();

  // Vérifie si les coordonnées GPS sont disponibles.
  bool get aLocalisation => latitude != null && longitude != null;
}
