
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../modele/endroit.dart';

// NOTIFIER : gère l'état de la liste des endroits favoris.
class EndroitsNotifier extends Notifier<List<Endroit>> {

  // Initialise la liste des endroits.
  @override
  List<Endroit> build() {
    return [];
  }

  // Ajoute un nouvel endroit au début de la liste.
  void ajouterEndroit({
    required String nom,
    required File image,
    double? latitude,
    double? longitude,
    String? adresse,
  }) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );

    state = [nouvelEndroit, ...state];
  }

  // Supprime un endroit à partir de son identifiant.
  void supprimerEndroit(String id) {
    state = state
        .where((endroit) => endroit.id != id)
        .toList();
  }
}

// PROVIDER : rend le notifier accessible dans l'application.
final endroitsProvider =
    NotifierProvider<EndroitsNotifier, List<Endroit>>(
  EndroitsNotifier.new,
);
