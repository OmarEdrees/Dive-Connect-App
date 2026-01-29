part of 'create_tourist_account_cubit.dart';
sealed class CreateTouristAccountState {}

final class CreateTouristAccountInitial extends CreateTouristAccountState {}
final class CreateTouristAccountChangeStep extends CreateTouristAccountState {
  final int step;

  CreateTouristAccountChangeStep({required this.step});
}
final class BackFromCompleteTouristProfile extends CreateTouristAccountState {}
final class CreateTouristAccountLoading extends CreateTouristAccountState {}
final class CreateTouristAccountSuccess extends CreateTouristAccountState {}
final class CreateTouristAccountFailed extends CreateTouristAccountState {
  final String error;
  CreateTouristAccountFailed({required this.error});
}
final class CreateTouristAccountUpdated extends CreateTouristAccountState {}
final class CreateTouristAccountLoadingPickImage extends CreateTouristAccountState {}
final class CreateTouristAccountSuccessPickImage extends CreateTouristAccountState {}
final class CreateTouristAccountFailedPickImage extends CreateTouristAccountState {
  final String error;
  CreateTouristAccountFailedPickImage({required this.error});
}
