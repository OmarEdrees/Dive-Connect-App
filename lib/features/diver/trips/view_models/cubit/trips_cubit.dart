import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/get_stream_data.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'trips_state.dart';

class TripsCubit extends Cubit<TripsState> {
  TripsCubit() : super(TripsInitial());

  StreamSubscription? _streamSubscription;
  List<TripModel> trips = [];

  Future<void> fetchTrips() async {
    try {
      emit(TripsLoading());
      _streamSubscription = streamDataWithSpecificId(
              tableName: "trips",
              primaryKey: "diver_id",
              id: getIt<SupabaseClient>().auth.currentUser!.id)
          .listen(
        (event) {
          trips = event.map((e) => TripModel.fromJson(e)).toList();
          emit(TripsSuccess(trips: trips));
        },
        onError: (error) {
          emit(TripsFailure(errorMessage: error.toString()));
        },
      );
    } catch (e) {
      emit(TripsFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
