import 'package:dive_connect/core/helper/location/location_permission.dart';
import 'package:geolocator/geolocator.dart';

Future<Position> getCurrentLocation() async {
  // هل خدمة الموقع شغالة؟
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Location services are disabled');
  }

  // هل الإذن متاخد؟
  bool hasPermission = await requestLocationPermission();
  if (!hasPermission) {
    throw Exception('Location permission denied');
  }

  return await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );
}
