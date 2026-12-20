import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

// VIEW : récupération et affichage de la position GPS.
class LocalisationPrise extends StatefulWidget {
  final void Function(double lat, double lng, String adresse)
  onLocalisationSelectionnee;

  const LocalisationPrise({
    super.key,
    required this.onLocalisationSelectionnee,
  });

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;

  bool _chargement = false;

  GoogleMapController? _mapController;

  // Instance Geocoding : obligatoire avec geocoding 5.x.
  final Geocoding _geocoding = Geocoding();

  Future<void> _obtenirLocalisation() async {
    if (_chargement) return;

    setState(() {
      _chargement = true;
    });

    try {
      // 1. Vérifier le service GPS.
      final bool serviceActif = await Geolocator.isLocationServiceEnabled();

      if (!serviceActif) {
        throw Exception('Veuillez activer le GPS de votre appareil.');
      }

      // 2. Vérifier les permissions.
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        throw Exception('Autorisation de localisation refusée.');
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Autorisation bloquée. Activez-la dans les paramètres.',
        );
      }

      // 3. Récupérer la position GPS.
      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      final double lat = position.latitude;
      final double lng = position.longitude;

      // 4. Convertir les coordonnées en adresse.
      String adresse = 'Adresse non disponible';

      try {
        final List<Placemark> placemarks = await _geocoding
            .placemarkFromCoordinates(lat, lng);

        if (placemarks.isNotEmpty) {
          final Placemark lieu = placemarks.first;

          final List<String> elements = [
            lieu.name ?? '',
            lieu.subLocality ?? '',
            lieu.locality ?? '',
            lieu.administrativeArea ?? '',
            lieu.country ?? '',
          ];

          final List<String> elementsValides = elements
              .where((element) => element.trim().isNotEmpty)
              .toSet()
              .toList();

          if (elementsValides.isNotEmpty) {
            adresse = elementsValides.join(', ');
          }
        }
      } catch (e) {
        debugPrint('Erreur géocodage : $e');
      }

      if (!mounted) return;

      // 5. Actualiser les données.
      setState(() {
        _latitude = lat;
        _longitude = lng;
        _adresse = adresse;
      });

      // 6. Transmettre au formulaire parent.
      widget.onLocalisationSelectionnee(lat, lng, adresse);

      // 7. Centrer Google Maps.
      await _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(LatLng(lat, lng), 15),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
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
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_chargement) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_latitude != null && _longitude != null) {
      final LatLng position = LatLng(_latitude!, _longitude!);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _adresse ?? 'Adresse non disponible',
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 12),

          Text(
            'Latitude : $_latitude\n'
            'Longitude : $_longitude',
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 200,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: position,
                  zoom: 15,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('endroit_favori'),
                    position: position,
                    infoWindow: InfoWindow(title: _adresse ?? 'Endroit favori'),
                  ),
                },
                onMapCreated: (controller) {
                  _mapController = controller;
                },
                zoomControlsEnabled: true,
                myLocationButtonEnabled: false,
                mapToolbarEnabled: false,
              ),
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: _obtenirLocalisation,
            icon: const Icon(Icons.refresh),
            label: const Text('Actualiser la localisation'),
          ),
        ],
      );
    }

    return Center(
      child: OutlinedButton.icon(
        onPressed: _obtenirLocalisation,
        icon: const Icon(Icons.location_on),
        label: const Text('Obtenir ma localisation'),
      ),
    );
  }
}
