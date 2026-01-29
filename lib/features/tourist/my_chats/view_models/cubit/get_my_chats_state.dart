part of 'get_my_chats_cubit.dart';

@immutable
sealed class GetMyChatsState {}

final class GetMyChatsInitial extends GetMyChatsState {}
final class GetMyChatsLoading extends GetMyChatsState {}
final class GetMyChatsSuccess extends GetMyChatsState {}
final class GetMyChatsFailure extends GetMyChatsState {
  final String message;
  GetMyChatsFailure({required this.message});
}
final class EmptyChats extends GetMyChatsState {}
