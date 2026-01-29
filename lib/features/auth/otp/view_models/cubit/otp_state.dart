part of 'otp_cubit.dart';

@immutable
sealed class OtpState {}

final class OtpInitial extends OtpState {}
final class OtpLoading extends OtpState {}
final class OtpSuccess extends OtpState {}
final class OtpFailure extends OtpState {
  final String message;
  OtpFailure({required this.message});
}
// resend otp 
final class ResendOtpLoading extends OtpState {}
final class ResendOtpSuccess extends OtpState {}
final class ResendOtpFailure extends OtpState {
  final String message;
  ResendOtpFailure({required this.message});
}