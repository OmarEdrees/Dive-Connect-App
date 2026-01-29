part of 'create_diver_account_cubit.dart';

sealed class CreateDiverAccountState {}

final class CreateDiverAccountInitial extends CreateDiverAccountState {}
final class CreateDiverAccountLoading extends CreateDiverAccountState {}
final class CreateDiverAccountSuccess extends CreateDiverAccountState {}
final class CreateDiverAccountFailed extends CreateDiverAccountState {
  final String error;
  CreateDiverAccountFailed({required this.error});
}

final class CreateDiverAccountChangeStep extends CreateDiverAccountState {
  final int step;
  CreateDiverAccountChangeStep({required this.step});
}

final class BackFromCompleteDiverProfile extends CreateDiverAccountState {}

final class CreateDiverAccountUpdated extends CreateDiverAccountState {}

final class CreateDiverAccountLoadingPickImage
    extends CreateDiverAccountState {}

final class CreateDiverAccountSuccessPickImage extends CreateDiverAccountState {
  final File image;
  CreateDiverAccountSuccessPickImage({required this.image});
}

final class CreateDiverAccountFailedPickImage extends CreateDiverAccountState {
  final String error;
  CreateDiverAccountFailedPickImage({required this.error});
}

final class CreateDiverAccountLoadingPickCertificate
    extends CreateDiverAccountState {}

final class CreateDiverAccountSuccessPickCertificate
    extends CreateDiverAccountState {
  final File image;
  CreateDiverAccountSuccessPickCertificate({required this.image});
}

final class CreateDiverAccountFailedPickCertificate
    extends CreateDiverAccountState {
      final String error;
      CreateDiverAccountFailedPickCertificate({required this.error});
    }
