import 'dart:async';
import 'dart:developer';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/add_data.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/features/chat/models/message_model.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit({required this.customerChatModel}) : super(ChatLoading()) {
    _loadMessages();
  }

  final UserChatModel customerChatModel;
  StreamSubscription? _streamSubscription;
  final supabase = getIt<SupabaseClient>();
  final messageController = TextEditingController();

  void _loadMessages() {
    _streamSubscription = streamDataWithSpecificId(
      tableName: "chats",
      id: customerChatModel.touristId + customerChatModel.diverId,
      primaryKey: 'id',
    ).listen((data) {
      if (data.isNotEmpty) {
        final dynamic messagesData = data[0]['messages'];
        final List<dynamic> messagesJson =
            (messagesData is List) ? messagesData : [];
        final List<ChatMessage> messages =
            messagesJson.map((json) => ChatMessage.fromJson(json)).toList();
        emit(ChatLoaded(messages: messages));
      } else {
        if (data.isEmpty) {
          addData(tableName: "chats", data: {
            "id": customerChatModel.touristId + customerChatModel.diverId,
            "tourist_id": customerChatModel.touristId,
            "diver_id": customerChatModel.diverId
          });
        }
        emit(ChatLoaded(messages: []));
      }
    });
  }

  Future<void> addMessage({required String text}) async {
    if (messageController.text.isNotEmpty) {
      try {
        final chatData = await supabase
            .from("chats")
            .select("messages")
            .eq("id", customerChatModel.id)
            .maybeSingle();
        final dynamic messagesData = chatData?['messages'] ?? [];
        final List<dynamic> messagesJson =
            (messagesData is List) ? messagesData : [];
        final List<ChatMessage> messages =
            messagesJson.map((json) => ChatMessage.fromJson(json)).toList();
        final newMessage =
            ChatMessage(message: text, id: supabase.auth.currentUser!.id);
        messages.add(newMessage);
        log("messages: $messages");
        log("customerChatModel.id: ${customerChatModel.id}");
        await supabase.from("chats").update({
          "messages": messages.map((m) => m.toJson()).toList(),
        }).eq("id", customerChatModel.id);
        messageController.clear();
        emit(ChatLoaded(messages: messages));
      } catch (e) {
        emit(ChatFailed(error: e.toString()));
      }
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
