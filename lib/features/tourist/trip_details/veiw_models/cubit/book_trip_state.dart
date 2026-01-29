part of 'book_trip_cubit.dart';

abstract class BookTripState {}

class BookTripInitial extends BookTripState {}

class GetDiversLoading extends BookTripState {}

class GetDiversSuccess extends BookTripState {}

class GetDiversFailure extends BookTripState {
  final String message;

  GetDiversFailure({required this.message});
}

class BookTripLoading extends BookTripState {}

class BookTripSuccess extends BookTripState {}

class BookTripFailure extends BookTripState {
  final String message;

  BookTripFailure({required this.message});
}

class SelectDiver extends BookTripState {}

class SelectDateTime extends BookTripState {}

class AddReviewLoading extends BookTripState {}

class AddReviewSuccess extends BookTripState {}

class AddReviewFailure extends BookTripState {
  final String message;

  AddReviewFailure({required this.message});
}

class GetReviewsLoading extends BookTripState {}

class GetReviewsSuccess extends BookTripState {}

class GetReviewsFailure extends BookTripState {
  final String message;

  GetReviewsFailure({required this.message});
}

class GetReviewsEmpty extends BookTripState {}

class ShowReviewDialog extends BookTripState {
  final String message;

  ShowReviewDialog({required this.message});
}