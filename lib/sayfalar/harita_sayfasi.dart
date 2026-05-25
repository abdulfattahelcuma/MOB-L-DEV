import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../modeller/sehir.dart';

class MapScreen extends StatelessWidget {
  final Sehir sehir;

  const MapScreen({super.key, required this.sehir});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: const Color(0xFF1E1E1E).withOpacity(0.7),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(sehir.enlem, sehir.boylam),
          initialZoom: 13.0,
        ),
        children: [
          TileLayer(
            // يمكن استخدام مزود خرائط داكن، هذا لـ openstreetmap القياسي
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.gezgin',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(sehir.enlem, sehir.boylam),
                width: 120,
                height: 120,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFD4AF37)),
                      ),
                      child: Text(
                        sehir.isim,
                        style: const TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Icon(
                      Icons.location_on,
                      color: Color(0xFFD4AF37),
                      size: 50,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
