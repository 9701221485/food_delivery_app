import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:food_delivery_app/cubits/cart_cubit.dart';
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  final double? latitude;
  final double? longitude;
  const MapScreen({super.key, this.latitude, this.longitude});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng? selectedLocation;
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    if (widget.latitude != null && widget.longitude != null) {
      selectedLocation = LatLng(widget.latitude!, widget.longitude!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Location'),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: selectedLocation ??
                  const LatLng(37.7749, -122.4194), // Default to San Francisco
              initialZoom: 13.0,
              onTap: (tapPosition, point) {
                setState(() {
                  selectedLocation = point;
                });
              },
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.food_delivery_app',
              ),
              if (selectedLocation != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 40.0,
                      height: 40.0,
                      point: selectedLocation!,
                      child: const Icon(Icons.location_on,
                          color: Colors.red, size: 40),
                    ),
                  ],
                ),
            ],
          ),
          if (selectedLocation != null)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: ElevatedButton(
                onPressed: () {
                  context.read<CartCubit>().updateLocation(
                      selectedLocation!.latitude, selectedLocation!.longitude);
                  Navigator.pop(context, selectedLocation);
                },
                child: const Text('Confirm Location'),
              ),
            ),
        ],
      ),
    );
  }
}
