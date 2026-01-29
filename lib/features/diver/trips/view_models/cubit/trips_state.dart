part of 'trips_cubit.dart';

@immutable
sealed class TripsState {}

final class TripsInitial extends TripsState {}
final class TripsLoading extends TripsState {}
final class TripsSuccess extends TripsState {
  final List<TripModel> trips;

  TripsSuccess({required this.trips});
}
final class TripsFailure extends TripsState {
  final String errorMessage;
  TripsFailure({required this.errorMessage});
}