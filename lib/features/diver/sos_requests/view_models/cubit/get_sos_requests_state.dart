part of 'get_sos_requests_cubit.dart';

@immutable
sealed class GetSosRequestsState {}

final class GetSosRequestsInitial extends GetSosRequestsState {}

final class GetSosRequestsLoading extends GetSosRequestsState {}

final class GetSosRequestsSuccess extends GetSosRequestsState {}

final class GetSosRequestsFailure extends GetSosRequestsState {
  final String message;
  GetSosRequestsFailure({required this.message});
}

final class EmptySosRequests extends GetSosRequestsState {}
//---------------------------
final class UpdateRequestStatusLoading extends GetSosRequestsState {}

final class UpdateRequestStatusSuccess extends GetSosRequestsState {}

final class UpdateRequestStatusFailure extends GetSosRequestsState {
  final String message;
  UpdateRequestStatusFailure({required this.message});
}
