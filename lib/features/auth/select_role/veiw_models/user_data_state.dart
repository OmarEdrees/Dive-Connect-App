part of 'user_data_cubit.dart';

abstract class UserRoleState {}

class UserRoleInitial extends UserRoleState {}

class SelectUserDiver extends UserRoleState {}

class SelectUserTourist extends UserRoleState {}

class NoUserSelected extends UserRoleState {}

class UserRoleSelected extends UserRoleState {}
