import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PickLocationScreen extends StatefulWidget {
  const PickLocationScreen({super.key});

  @override
  State<PickLocationScreen> createState() => _PickLocationScreenState();
}

class _PickLocationScreenState extends State<PickLocationScreen> {
  LatLng? selectedLocation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LocaleKeys.diver_PickLocation.tr())),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(27.0, 30.0), // Default Egypt
          zoom: 6.5,
        ),
        onTap: (LatLng latLng) {
          setState(() {
            selectedLocation = latLng;
          });
        },
        markers: selectedLocation != null
            ? {
                Marker(
                  markerId: MarkerId("selected"),
                  position: selectedLocation!,
                ),
              }
            : {},
      ),
      floatingActionButton: selectedLocation != null
          ? FloatingActionButton(
              onPressed: () {
                Navigator.pop(context, selectedLocation);
              },
              child: Icon(Icons.check),
            )
          : null,
    );
  }
}
