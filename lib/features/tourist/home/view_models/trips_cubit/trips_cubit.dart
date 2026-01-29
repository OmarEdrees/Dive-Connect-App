import 'dart:async';
import 'dart:developer';

import 'package:dive_connect/core/helper/location/find_nearest_place.dart';
import 'package:dive_connect/core/helper/location/get_current_location.dart';
import 'package:dive_connect/core/helper/location/location_permission.dart';
import 'package:dive_connect/core/network/supabase/database/get_stream_data.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:dive_connect/features/tourist/home/view_models/trips_cubit/trips_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(TripsState(loading: true)) {
    _init();
  }

  Position? _currentLocation;
  StreamSubscription? _subscription;

  /// init flow
  Future<void> _init() async {
    try {
      emit(state.copyWith(loading: true));

      // 1️⃣ طلب الإذن
      final hasPermission = await requestLocationPermission();
      emit(state.copyWith(locationEnabled: hasPermission));

      log('Location permission: $hasPermission');

      // 2️⃣ محاولة جلب الموقع (لو الإذن موجود)
      if (hasPermission) {
        try {
          _currentLocation = await getCurrentLocation();
          log(
            'Current location: '
            '${_currentLocation!.latitude}, '
            '${_currentLocation!.longitude}',
          );
        } catch (e) {
          // فشل GPS → نكمّل عادي بدون فلترة
          log('Failed to get location: $e');
          _currentLocation = null;
        }
      }

      // 3️⃣ الاستماع للرحلات
      _listenToTrips();
    } catch (e) {
      emit(state.copyWith(
        error: e.toString(),
        loading: false,
      ));
    }
  }

  void _listenToTrips() {
    _subscription?.cancel();

    _subscription = streamData(tableName: 'trips').listen(
      (data) async {
        final allTrips = data.map((e) => TripModel.fromJson(e)).toList();

        List<TripModel> resultTrips = allTrips;

        // 4️⃣ فلترة حسب القرب (لو الموقع موجود)
        if (_currentLocation != null) {
          try {
            resultTrips = await findNearbyPlaces(
              allPlaces: allTrips,
              currentLocation: _currentLocation!,
            );
            log('Nearby trips: ${resultTrips.length}');
          } catch (e) {
            log('Error while filtering nearby trips: $e');
            resultTrips = allTrips;
          }
        }

        emit(state.copyWith(
          trips: resultTrips,
          loading: false,
          error: null,
        ));
      },
      onError: (e) {
        emit(state.copyWith(
          error: e.toString(),
          loading: false,
        ));
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
