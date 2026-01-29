part of 'get_tourist_profile_cubit.dart';

@immutable
sealed class GetTouristProfileState {}

final class GetTouristProfileInitial extends GetTouristProfileState {}
final class GetTouristProfileLoading extends GetTouristProfileState {}
final class GetTouristProfileFailure extends GetTouristProfileState {
  final String error;

  GetTouristProfileFailure({required this.error});
}
final class GetTouristProfileSuccess extends GetTouristProfileState {}
