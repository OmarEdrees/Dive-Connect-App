part of 'sign_in_cubit.dart';

@immutable
abstract class SignInState {}

class SignInInitial extends SignInState {}

class SignInSuccess extends SignInState {
  final String route;

  SignInSuccess({required this.route});
}

class SignInFailure extends SignInState {
  final String errorMessage;

  SignInFailure({required this.errorMessage});
}
class CompleteProfile extends SignInState {
  final String message;

  CompleteProfile({required this.message});
}

class SignInLoading extends SignInState {}
