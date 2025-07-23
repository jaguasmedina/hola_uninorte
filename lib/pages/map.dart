import 'package:flutter/material.dart';

// import '../widgets/google_maps.dart';
import '../widgets/open_street_maps.dart';

// ############################################
// View para la pantalla de mapa
// ############################################

class Map extends StatelessWidget {
  const Map({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      // child: GoogleMaps(), // Se cambió el mapa de google maps a open street maps
      child: OpenStreetMaps(),
    );
  }
}
