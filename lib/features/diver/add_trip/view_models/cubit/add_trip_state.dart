part of 'add_trip_cubit.dart';

@immutable
sealed class AddTripState {}

final class AddTripInitial extends AddTripState {}
final class AddTripLoading extends AddTripState {}
final class AddTripSuccess extends AddTripState {}
final class AddTripFailure extends AddTripState {
  final String errorMessage;
  AddTripFailure({required this.errorMessage});
}
//
final class PickImageLoading extends AddTripState {}
final class PickImageSuccess extends AddTripState {}
final class PickImageFailure extends AddTripState {
  final String errorMessage;
  PickImageFailure({required this.errorMessage});
}
// 
final class EnableLocation extends AddTripState {}