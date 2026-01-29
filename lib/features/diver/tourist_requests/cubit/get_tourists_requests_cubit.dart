import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/core/notifications/fcm_notification.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/diver/tourist_requests/models/booking_trip_model.dart';
import 'package:dive_connect/features/tourist/home/models/trip_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_tourists_requests_state.dart';

class GetTouristRequestsCubit extends Cubit<GetTouristRequestsState> {
  GetTouristRequestsCubit() : super(GetTouristRequestsLoading()) {
    fetchRequests();
  }

  List<TouristRequestModel> bookings = [];
  List<TouristRequestModel> waitingrequests = [];
  List<TouristRequestModel> processingrequests = [];
  List<TouristRequestModel> completedrequests = [];
  StreamSubscription? _streamSubscription;

  Future<void> fetchRequests() async {
    try {
      _streamSubscription?.cancel();
      _streamSubscription = streamDataWithSpecificId(
        tableName: "bookings",
        primaryKey: 'diver_id',
        id: getIt<SupabaseClient>().auth.currentUser!.id,
      ).listen(
        (event) async {
          if (event.isNotEmpty) {
            bookings =
                event.map((e) => TouristRequestModel.fromJson(e)).toList();
            waitingrequests.clear();
            processingrequests.clear();
            completedrequests.clear();
            for (var booking in bookings) {
              try {
                final userResponse = await getIt<SupabaseClient>()
                    .from("users")
                    .select()
                    .eq("id", booking.touristId)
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
                emit(GetTouristRequestsFailure(
                    message: "Error fetching user or trip data: $e"));
              }
            }

            for (var booking in bookings) {
              if (booking.status == 'waiting_for_diver') {
                waitingrequests.add(booking);
              } else if (booking.status == 'active') {
                processingrequests.add(booking);
              } else if (booking.status == 'completed') {
                completedrequests.add(booking);
              }
            }
            emit(GetTouristRequestsSuccess());
          }
          {
            emit(GetTouristRequestsEmpty());
          }
        },
        onError: (error) {
          emit(GetTouristRequestsFailure(message: error.toString()));
        },
      );
    } catch (e) {
      emit(GetTouristRequestsFailure(message: e.toString()));
    }
  }

  Future<void> updateRequestStatus(
    String bookingId,
    String newStatus,
    String touristId,
  ) async {
    try {
      emit(UpdateRequestStatusLoading());

      final supabase = getIt<SupabaseClient>();
      await supabase
          .from("bookings")
          .update({'status': newStatus}).eq("id", bookingId);
      final userData = await supabase
          .from("users")
          .select("tokens")
          .eq("id", touristId)
          .maybeSingle();

      if (userData != null && userData['tokens'] != null) {
        final List<dynamic> tokens = userData['tokens'];
        for (final token in tokens) {
          await getIt<NotificationsHelper>().sendNotification(
            title: "Booking Update",
            body: "Your booking status is now: $newStatus",
            token: token,
          );
        }
      }

      emit(UpdateRequestStatusSuccess());
    } catch (e) {
      emit(UpdateRequestStatusFailure(message: "Failed to update status: $e"));
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
