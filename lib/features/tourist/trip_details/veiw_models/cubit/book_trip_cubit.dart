import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/add_data.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:dive_connect/features/tourist/trip_details/models/review_model.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'book_trip_state.dart';

class BookTripCubit extends Cubit<BookTripState> {
  BookTripCubit({required this.tripId}) : super(BookTripInitial()) {
    getReviews();
    getDivers();
  }
  final String tripId;
  List<DiverModel> divers = [];
  final diverIdController = TextEditingController();
  final reviewController = TextEditingController();
  final notesController = TextEditingController();
  DateTime? selectedDateTime;
  double rating = 2;

  void setSelectedDateTime(DateTime dateTime) {
    selectedDateTime = dateTime;
    emit(BookTripInitial()); // Refresh state to update UI
  }

  getDivers() async {
    try {
      emit(GetDiversLoading());
      final response =
          await getIt<SupabaseClient>().from('divers_profiles').select();
      divers = response.map((e) => DiverModel.fromJson(e)).toList();
      emit(GetDiversSuccess());
    } on Exception catch (e) {
      emit(GetDiversFailure(message: e.toString()));
    }
  }

  // book
  bookTrip({required String tripId}) async {
    try {
      if (diverIdController.text.isEmpty) {
        emit(SelectDiver());
        return;
      }
      if (selectedDateTime == null) {
        emit(SelectDateTime());
        return;
      }
      emit(BookTripLoading());
      await addData(tableName: 'bookings', data: {
        'tourist_id': getIt<SupabaseClient>().auth.currentUser!.id,
        'diver_id': diverIdController.text,
        'diver_name': divers
            .firstWhere((element) => element.userId == diverIdController.text)
            .fullName,
        'trip_id': tripId,
        'scheduled_date': selectedDateTime!.toIso8601String(),
        'notes': notesController.text,
        'status': 'pending',
      });
      emit(BookTripSuccess());
    } on Exception catch (e) {
      log("error: $e.toString()");
      emit(BookTripFailure(message: e.toString()));
    }
  }

  // add review
  addReview({required String tripId}) async {
    try {
      final currentUserId = getIt<SupabaseClient>().auth.currentUser!.id;
      final hasReviewed = reviews.any((review) => review.userId == currentUserId);

      if (hasReviewed) {
        emit(ShowReviewDialog(message: "You have already reviewed this trip."));
        return;
      }
      emit(AddReviewLoading());
      addData(tableName: "trip_reviews", data: {
        'trip_id': tripId,
        'user_id': getIt<SupabaseClient>().auth.currentUser!.id,
        'rating': rating,
        'comment': reviewController.text,
      });
      emit(AddReviewSuccess());
    } on Exception catch (e) {
      emit(AddReviewFailure(message: e.toString()));
    }
  }

  List<ReviewModel> reviews = [];
  StreamSubscription? _reviewsSubscription;

  Future<void> getReviews() async {
    try {
      emit(GetReviewsLoading());
      _reviewsSubscription?.cancel();
      _reviewsSubscription = streamDataWithSpecificId(
        tableName: 'trip_reviews',
        id: tripId,
        primaryKey: 'trip_id',
      ).listen(
        (response) async {
          if (response.isNotEmpty) {
            reviews = (response).map((e) => ReviewModel.fromJson(e)).toList();

            for (var i = 0; i < reviews.length; i++) {
              final userResponse = await getIt<SupabaseClient>()
                  .from('users')
                  .select()
                  .eq('id', reviews[i].userId)
                  .single();
              reviews[i] = reviews[i].copyWith(
                user: UserModel.fromJson(userResponse),
              );
            }
          }
          emit(GetReviewsSuccess());
        },
        onError: (error) {
          emit(GetReviewsFailure(message: error.toString()));
        },
      );
    } on Exception catch (e) {
      emit(GetReviewsFailure(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _reviewsSubscription?.cancel();
    return super.close();
  }
}
