import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/database/stream_data_with_spacific.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_customer_chats_state.dart';

class GetCustomerChatsCubit extends Cubit<GetCustomerChatsState> {
  GetCustomerChatsCubit() : super(GetCustomerChatsLoading()) {
    _loadChats();
  }

  final SupabaseClient supabase = getIt<SupabaseClient>();
  StreamSubscription<List<Map<String, dynamic>>>? _streamSubscription;
  List<UserChatModel> chats = [];

  void _loadChats() {
    try {
      _streamSubscription = streamDataWithSpecificId(
              tableName: "chats",
              id: supabase.auth.currentUser!.id,
              primaryKey: 'diver_id')
          .listen((data) async {
        if (data.isNotEmpty) {
          chats = data.map((e) => UserChatModel.fromJson(e)).toList();
          for (final chat in chats) {
            final userResponse = await supabase
                .from('users')
                .select()
                .eq('id', chat.touristId)
                .single();
            chat.customer = UserModel.fromJson(userResponse);
          }
          emit(GetCustomerChatsSuccess());
        } else {
          emit(EmptyCustomerChats());
        }
      }, onError: (error) {
        emit(GetCustomerChatsFailure(message: error.toString()));
      });
    } on Exception catch (e) {
      emit(GetCustomerChatsFailure(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
