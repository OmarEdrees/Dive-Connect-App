part of 'get_divers_cubit.dart';

@immutable
sealed class GetDiversState {}

final class GetDiversInitial extends GetDiversState {}
final class GetDiversLoading extends GetDiversState {}
final class GetDiversSuccess extends GetDiversState {}
final class GetDiversFailure extends GetDiversState {
  final String errorMessage;
  GetDiversFailure({required this.errorMessage});
}
