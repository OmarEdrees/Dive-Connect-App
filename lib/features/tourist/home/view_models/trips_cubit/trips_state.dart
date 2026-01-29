import 'package:dive_connect/features/tourist/home/models/trip_model.dart';

class TripsState {
  final List<TripModel> trips;
  final bool locationEnabled;
  final bool loading;
  final String? error;

  TripsState({
    this.trips = const [],
    this.locationEnabled = false,
    this.loading = false,
    this.error,
  });

  TripsState copyWith({
    List<TripModel>? trips,
    bool? locationEnabled,
    bool? loading,
    String? error,
  }) {
    return TripsState(
      trips: trips ?? this.trips,
      locationEnabled: locationEnabled ?? this.locationEnabled,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}
