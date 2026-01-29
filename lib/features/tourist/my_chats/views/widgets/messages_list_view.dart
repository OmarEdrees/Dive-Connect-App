import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:dive_connect/features/tourist/my_chats/views/widgets/diver_message_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MessagesListView extends StatelessWidget {
  const MessagesListView({
    super.key,
    required this.chats,
  });
  final List<UserChatModel> chats;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: chats.isEmpty
          ? Center(
              child: Lottie.asset(AppLotties.noRequestsLottie),
            )
          : ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: chats.length,
              itemBuilder: (context, index) {
                return DiverMessageListTile(
                  userChatModel: chats[index],
                );
              },
            ),
    );
  }
}
