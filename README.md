# Gestion des endroits favoris

Application mobile développée avec **Flutter et Dart** permettant d'enregistrer, consulter et gérer ses endroits favoris.

## Présentation

Cette application permet à l'utilisateur de :
- Ajouter un endroit favori.
- Enregistrer le nom et l'adresse d'un endroit.
- Prendre ou sélectionner une photo.
- Récupérer la position géographique avec le GPS.
- Consulter les détails des endroits enregistrés.
- Afficher la liste des endroits favoris.

## Technologies utilisées

- Flutter
- Dart
- Geolocator
- Geocoding
- Google Maps Flutter
- UUID

## Architecture du projet

Le projet respecte l'architecture MVC (Model – View – Controller).

```text
lib/
├── controllers/
│   └── endroits_controller.dart
├── modele/
│   └── endroit.dart
├── providers/
│   └── endroits_provider.dart
├── vue/
│   ├── ajout_endroit.dart
│   ├── endroit_detail.dart
│   └── endroits_interface.dart
├── widgets/
│   ├── endroits_list.dart
│   ├── image_prise.dart
│   └── localisation_prise.dart
└── main.dart
```

## Installation

Prérequis :
- Flutter SDK
- Dart SDK
- Android Studio ou Visual Studio Code

Récupérer le projet :

```bash
git clone https://github.com/jeanmarierebisiky/gestion_endroits_favoris.git
```

Accéder au dossier :

```bash
cd gestion_endroits_favoris
```

Installer les dépendances :

```bash
flutter pub get
```

Lancer l'application :

```bash
flutter run
```

## Génération APK

Pour générer une version Android :

```bash
flutter build apk --release
```

## Vérification du code

```bash
flutter analyze
```

## Statut du projet

- Architecture MVC mise en place.
- Analyse Flutter sans erreur.
- Version Android compilable.

## Auteur

Projet pédagogique de développement mobile avec Flutter.

**GitHub :** https://github.com/jeanmarierebisiky