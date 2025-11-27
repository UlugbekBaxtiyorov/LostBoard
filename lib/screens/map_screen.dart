import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../providers/item_provider.dart';
import '../models/item_model.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;

  Set<Marker> _buildMarkers(List<Item> items) {
    final Set<Marker> markers = {};
    for (var item in items) {
      markers.add(
        Marker(
          markerId: MarkerId(item.id),
          position: LatLng(item.latitude, item.longitude),
          infoWindow: InfoWindow(
            title: item.title,
            snippet: item.category,
          ),
        ),
      );
    }
    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Items Map'),
      ),
      body: Consumer<ItemProvider>(
        builder: (context, provider, child) {
          if (provider.items.isEmpty) {
            return const Center(
              child: Text('No items to display on map'),
            );
          }

          // Calculate center of all items
          double avgLat = 0;
          double avgLng = 0;
          for (var item in provider.items) {
            avgLat += item.latitude;
            avgLng += item.longitude;
          }
          avgLat /= provider.items.length;
          avgLng /= provider.items.length;

          final markers = _buildMarkers(provider.items);

          return GoogleMap(
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
            },
            initialCameraPosition: CameraPosition(
              target: LatLng(avgLat, avgLng),
              zoom: 12.0,
            ),
            markers: markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          );
        },
      ),
    );
  }
}

