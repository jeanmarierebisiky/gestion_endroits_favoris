import 'dart:io';

import 'package:flutter/material.dart';

import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_off, size: 70, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Aucun endroit favori enregistré.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Ajoutez votre premier endroit favori.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(10),

            leading: CircleAvatar(
              radius: 30,
              backgroundImage: FileImage(File(endroit.image.path)),
            ),

            title: Text(
              endroit.nom,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            subtitle: Text(
              endroit.adresse ?? 'Adresse non disponible',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            trailing: const Icon(Icons.arrow_forward_ios, size: 18),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EndroitDetail(endroit: endroit),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
