import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'get_my_chats_state.dart';

class GetMyChatsCubit extends Cubit<GetMyChatsState> {
  GetMyChatsCubit() : super(GetMyChatsLoading()) {
    _loadChats();
  }
  final SupabaseClient supabase = getIt<SupabaseClient>();
  StreamSubscription? _streamSubscription;
  List<UserChatModel> chats = [];

  void _loadChats() {
    try {
      _streamSubscription = streamDataWithSpecificId(
              tableName: "chats",
              id: supabase.auth.currentUser!.id,
              primaryKey: 'tourist_id')
          .listen((data) async {
        if (data.isNotEmpty) {
          chats = data.map((e) => UserChatModel.fromJson(e)).toList();
          for (final chat in chats) {
            final userResponse = await supabase
                .from('users')
                .select()
                .eq('id', chat.diverId)
                .single();
            chat.customer = UserModel.fromJson(userResponse);
          }
          emit(GetMyChatsSuccess());
        } else {
          emit(EmptyChats());
        }
      }, onError: (error) {
        emit(GetMyChatsFailure(message: error.toString()));
      });
    } on Exception catch (e) {
      emit(GetMyChatsFailure(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
