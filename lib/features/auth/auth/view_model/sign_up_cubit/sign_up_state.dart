part of 'sign_up_cubit.dart';

@immutable
abstract class SignUpState {}

class SignUpInitial extends SignUpState {}

class SignUpSuccess extends SignUpState {
  final String route;
  final String userId;
  SignUpSuccess({required this.route,required this.userId});
}

class SignUpFailure extends SignUpState {
  final String errorMessage;
  SignUpFailure({required this.errorMessage});
}

class SignUpLoading extends SignUpState {}

class PasswordDontMatch extends SignUpState {}
