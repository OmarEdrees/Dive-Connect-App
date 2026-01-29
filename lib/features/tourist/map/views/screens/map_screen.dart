import 'dart:developer';

import 'package:dive_connect/core/components/custom_circular_progress_indicator.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
  });

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng? sourceLatLng;

  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  late GoogleMapController mapController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    var tripLat = args['tripLat'];
    var tripLang = args['tripLng'];
    sourceLatLng = LatLng(tripLat, tripLang);
    _addMarkersAndLine();
  }

  void _addMarkersAndLine() {
    _markers.add(
      Marker(
        markerId: const MarkerId('source'),
        position: sourceLatLng!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Text(
          LocaleKeys.location_on_map.tr(),
          style: AppTextStyles.title20WhiteW500,
        ),
        backgroundColor: AppColors.thirdColor,
      ),
      body: sourceLatLng == null
          ? const Center(child: CustomCircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: CameraPosition(
                target: sourceLatLng!,
                zoom: 14,
              ),
              markers: _markers,
              polylines: _polylines,
              onMapCreated: (controller) => mapController = controller,
            ),
    );
  }
}
