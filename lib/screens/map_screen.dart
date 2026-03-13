import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fire Alert Map"),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(18.7883, 98.9853), // เชียงใหม่
          initialZoom: 10,
        ),
        children: [

TileLayer(
  urlTemplate: "https://a.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png",
  userAgentPackageName: "com.example.firealert",
),

          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(18.80, 98.98),
                width: 80,
                height: 80,
                child: const Icon(
                  Icons.local_fire_department,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}