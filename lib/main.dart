
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'vue/endroits_interface.dart';

// Point d'entrée de l'application.
void main() {
  runApp(
    const ProviderScope(
      child: MonApplication(),
    ),
  );
}

// Application principale.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mes endroits favoris',

      // Configuration du thème Material 3.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
      ),

      // Écran principal de l'application.
      home: const EndroitsInterface(),
    );
  }
}
