
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../modele/endroit.dart';

class EndroitDetail extends StatelessWidget {
  final Endroit endroit;

  const EndroitDetail({
    super.key,
    required this.endroit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails de l’endroit'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Photo de l'endroit.
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.file(
                endroit.image,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: Colors.grey.shade300,
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 60,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Nom de l'endroit.
            Text(
              endroit.nom,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Identifiant.
            ListTile(
              leading: const Icon(Icons.fingerprint),
              title: const Text('Identifiant'),
              subtitle: Text(endroit.id),
            ),

            // Adresse.
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Adresse'),
              subtitle: Text(
                endroit.adresse ?? 'Adresse non disponible',
              ),
            ),

            // Coordonnées GPS.
            if (endroit.aLocalisation) ...[
              ListTile(
                leading: const Icon(Icons.gps_fixed),
                title: const Text('Latitude'),
                subtitle: Text('${endroit.latitude}'),
              ),

              ListTile(
                leading: const Icon(Icons.gps_fixed),
                title: const Text('Longitude'),
                subtitle: Text('${endroit.longitude}'),
              ),

              const SizedBox(height: 15),

              // Google Maps.
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  height: 300,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: LatLng(
                        endroit.latitude!,
                        endroit.longitude!,
                      ),
                      zoom: 15,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('endroit'),
                        position: LatLng(
                          endroit.latitude!,
                          endroit.longitude!,
                        ),
                        infoWindow: InfoWindow(
                          title: endroit.nom,
                          snippet: endroit.adresse,
                        ),
                      ),
                    },
                    zoomControlsEnabled: true,
                    mapToolbarEnabled: true,
                  ),
                ),
              ),
            ] else
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Aucune localisation GPS enregistrée.',
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
