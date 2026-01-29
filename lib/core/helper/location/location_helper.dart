import 'dart:developer';
import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';

class LocationHelper {
  /// Get current position
  static Future<void> getCurrentPosition() async {
    // try {
    //   LocationPermission permission = await Geolocator.checkPermission();
    //   if (permission == LocationPermission.denied ||
    //       permission == LocationPermission.deniedForever) {
    //     permission = await Geolocator.requestPermission();
    //   }

    //   if (permission == LocationPermission.denied ||
    //       permission == LocationPermission.deniedForever) {
    //     return null;
    //   }

    //   return await Geolocator.getCurrentPosition(
    //     desiredAccuracy: LocationAccuracy.high,
    //   );
    // } catch (e) {
    //   log('Error getting current position: $e');
    //   return null;
    // }
  }

  /// Convert coordinates to city name
  static Future<String?> getCityNameFromCoordinates(
      double latitude, double longitude) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        log('City name: ${placemarks.first}');
        return placemarks.first.subAdministrativeArea ??
            placemarks.first.locality;
        
      }
      return null;
    } catch (e) {
      log('Error getting city name from coordinates: $e');
      return null;
    }
  }

  /// Return LatLng from Position
  // static LatLng? positionToLatLng(Position? position) {
  //   if (position == null) return null;
  //   return LatLng(position.latitude, position.longitude);
  // }
}
