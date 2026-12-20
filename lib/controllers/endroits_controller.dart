import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modele/endroit.dart';

import 'dart:io';

// CONTROLLER : gère la logique métier des endroits favoris.
class EndroitsController extends Notifier<List<Endroit>> {
  // Initialisation de la liste des endroits.
  @override
  List<Endroit> build() {
    return [];
  }

  // Ajouter un nouvel endroit.
  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    // Création d'un nouvel objet Endroit.
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );

    // Ajout en première position.
    state = [nouvelEndroit, ...state];
  }

  // Supprimer un endroit à partir de son identifiant.
  void supprimerEndroit(String id) {
    state = state.where((endroit) => endroit.id != id).toList();
  }
}
