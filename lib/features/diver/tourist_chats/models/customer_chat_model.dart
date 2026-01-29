import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/chat/models/message_model.dart';

class UserChatModel {
  final String id;
  final String touristId;
  final String diverId;
  UserModel? customer;
  final List<ChatMessage>? messages;

  UserChatModel(
      {required this.id,
      required this.diverId,
      required this.touristId,
      this.messages,
      this.customer});

  factory UserChatModel.fromJson(Map<String, dynamic> json) {
    return UserChatModel(
      id: json['id'],
      touristId: json['tourist_id'],
      diverId: json['diver_id'],
      messages: (json['messages'] as List<dynamic>)
          .map((messageJson) => ChatMessage.fromJson(messageJson))
          .toList(),
      customer: json['user'] != null ? UserModel.fromJson(json['user']) : null,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tourist_id': touristId,
      'diver_id': diverId,
      'user': customer?.toJson(),
      'messages': messages?.map((m) => m.toJson()).toList(),
    };
  }
}
