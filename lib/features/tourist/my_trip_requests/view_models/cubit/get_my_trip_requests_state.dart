part of 'get_my_trip_requests_cubit.dart';

@immutable
sealed class GetMyTripRequestsState {}

final class GetMyTripRequestsInitial extends GetMyTripRequestsState {}

final class GetMyTripRequestsLoading extends GetMyTripRequestsState {}

final class GetMyTripRequestsSuccess extends GetMyTripRequestsState {}

final class GetMyTripRequestsFailure extends GetMyTripRequestsState {
  final String message;

  GetMyTripRequestsFailure({required this.message});
}

final class EmptyTripRequests extends GetMyTripRequestsState {}
