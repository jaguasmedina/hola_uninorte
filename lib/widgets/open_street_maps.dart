import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:logger/logger.dart';

import '../controllers/user_data_controller.dart';

// ############################################
// Widget para el mapa con OpenStreetMap
// ############################################

// instancia de los controladores
final userDataController = Get.find<UserDataController>();

Logger logger = Logger();

class OpenStreetMaps extends StatefulWidget {
  const OpenStreetMaps({Key? key}) : super(key: key);

  @override
  State<OpenStreetMaps> createState() => _OpenStreetMapsState();
}

class _OpenStreetMapsState extends State<OpenStreetMaps> {
  // obtener los puntos del mapa
  final puntos = userDataController.person.puntosMapa;

  // instanciar el controlador del mapa
  late MapController mapController;

  // definir el centro del mapa (mismas coordenadas)
  final LatLng _center = const LatLng(11.019216389923553, -74.84913080112524);

  @override
  void initState() {
    super.initState();
    mapController = MapController();
  }

  @override
  Widget build(BuildContext context) {
    final puntos = userDataController.person.puntosMapa!;

    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: _center,
        initialZoom: 16.6, // mismo zoom que tenías
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all,
        ), // permite zoom y pan
      ),
      children: [
        // Capa de tiles de OpenStreetMap
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName:
              'com.tuapp.nombre', // cambia por el nombre de tu app
          maxZoom: 19,
        ),

        // Capa de marcadores
        MarkerLayer(
          markers: [
            for (var punto in puntos)
              Marker(
                point: LatLng(double.parse("${punto["latlng"]["latitude"]}"),
                    double.parse("${punto["latlng"]["longitude"]}")),
                width: 40,
                height: 40,
                child: GestureDetector(
                  onTap: () {
                    // Mostrar info del marcador
                    _showMarkerInfo(punto["title"], punto["desc"]);
                  },
                  child: const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 40,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  // Función para mostrar información del marcador (equivalente a InfoWindow)
  void _showMarkerInfo(String title, String description) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(description),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }
}
