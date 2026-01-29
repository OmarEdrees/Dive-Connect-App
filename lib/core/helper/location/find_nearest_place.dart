import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:geolocator/geolocator.dart';

Future<List<TripModel>> findNearbyPlaces(
    {required List<TripModel> allPlaces,
    required Position currentLocation}) async {
  List<TripModel> nearbyPlaces = allPlaces.map((place) {
    double distance = Geolocator.distanceBetween(
      currentLocation.latitude,
      currentLocation.longitude,
      (place.tripLat),
      (place.tripLng),
    );
    return place.copyWith(distance: distance);
  }).toList();
  nearbyPlaces.sort((a, b) => a.distance!.compareTo(b.distance!));
  return nearbyPlaces ;
}
