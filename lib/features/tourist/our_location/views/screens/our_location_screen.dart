import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/settings_screen_app_bar.dart';

class OurLocationScreen extends StatefulWidget {
  const OurLocationScreen({super.key});

  @override
  State<OurLocationScreen> createState() => _OurLocationScreenState();
}

class _OurLocationScreenState extends State<OurLocationScreen> {
  final LatLng _location = const LatLng(25.0672, 34.8780); // Marsa Alam, Egypt
  GoogleMapController? _mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(
        child: Column(
          children: [
            CustomAppBar( title: LocaleKeys.our_location.tr()),
            SizedBox(height: SizeConfig.height * 0.02),

            // Map
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: _location,
                      zoom: 12,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('our_location'),
                        position: _location,
                        infoWindow: InfoWindow(
                          title: LocaleKeys.our_location.tr(),
                          snippet: LocaleKeys.our_main_office.tr(),
                        ),
                      ),
                    },
                    onMapCreated: (controller) {
                      _mapController = controller;
                    },
                  ),
                ),
              ),
            ),

            // Contact Information
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.04,
                vertical: SizeConfig.height * 0.02,
              ),
              margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05), // Transparent
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LocaleKeys.visit_us.tr(),
                    style: AppTextStyles.title20WhiteW500,
                  ),
                  SizedBox(height: SizeConfig.height * 0.01),
                  Text(
                    '${LocaleKeys.mars_alam_egypt.tr()}\n'
                    'Phone: 01225084331\n'
                    'Email: diveconnect0@gmail.com',
                    style: AppTextStyles.title16White70,
                  ),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.height * 0.03),
          ],
        ),
      ),
    );
  }
}