import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/diver/tourist_requests/models/booking_trip_model.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_my_trip_requests_state.dart';

class GetMyTripRequestsCubit extends Cubit<GetMyTripRequestsState> {
  GetMyTripRequestsCubit() : super(GetMyTripRequestsLoading());

  List<TouristRequestModel> bookings = [];
  List<TouristRequestModel> pendingRequests = [];
  List<TouristRequestModel> waitingRequests = [];
  List<TouristRequestModel> processingRequests = [];
  List<TouristRequestModel> completedRequests = [];
  List<TouristRequestModel> rejectedRequests = [];

  StreamSubscription? _streamSubscription;

  int retryCount = 0;
  final int maxRetries = 3;

  Future<void> fetchMyTripRequests() async {
    try {
      _streamSubscription?.cancel();

      _streamSubscription = streamDataWithSpecificId(
        tableName: "bookings",
        primaryKey: 'tourist_id',
        id: getIt<SupabaseClient>().auth.currentUser!.id,
      ).listen(
        (event) async {
          if (event.isNotEmpty) {
            bookings =
                event.map((e) => TouristRequestModel.fromJson(e)).toList();
            pendingRequests.clear();
            waitingRequests.clear();
            rejectedRequests.clear();
            processingRequests.clear();
            completedRequests.clear();

            for (var booking in bookings) {
              try {
                final userResponse = await getIt<SupabaseClient>()
                    .from("users")
                    .select()
                    .eq("id", booking.diverId!)
                    .single();
                final tripResponse = await getIt<SupabaseClient>()
                    .from("trips")
                    .select()
                    .eq("id", booking.tripId)
                    .single();
                final index = bookings.indexOf(booking);
                bookings[index] = booking.copyWith(
                  user: UserModel.fromJson(userResponse),
                  trip: TripModel.fromJson(tripResponse),
                );
              } catch (e) {
                emit(GetMyTripRequestsFailure(
                    message: "Error fetching user or trip data: $e"));
              }
            }

            for (var booking in bookings) {
              if (booking.status == 'waiting_for_diver') {
                waitingRequests.add(booking);
              } else if (booking.status == 'pending') {
                pendingRequests.add(booking);
              } else if (booking.status == 'rejected') {
                rejectedRequests.add(booking);
              } else if (booking.status == 'active') {
                processingRequests.add(booking);
              } else if (booking.status == 'completed') {
                completedRequests.add(booking);
              }
            }
            emit(GetMyTripRequestsSuccess());
          } else {
            emit(EmptyTripRequests());
          }
        },
        onError: (error) async {
          if (retryCount < maxRetries) {
            retryCount++;
            emit(GetMyTripRequestsLoading());
            await Future.delayed(const Duration(seconds: 1));
            fetchMyTripRequests();
          } else {
            emit(GetMyTripRequestsFailure(message: error.toString()));
          }
        },
      );
    } catch (e) {
      emit(GetMyTripRequestsFailure(message: e.toString()));
    }
  }
}
