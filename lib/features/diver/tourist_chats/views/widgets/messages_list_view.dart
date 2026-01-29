import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:dive_connect/features/diver/tourist_chats/veiw_models/cubit/get_customer_chats_cubit.dart';
import 'package:dive_connect/features/diver/tourist_chats/views/widgets/message_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MessagesListView extends StatelessWidget {
  const MessagesListView({
    super.key,
    required this.cubit,
  });

  final GetCustomerChatsCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: cubit.chats.isEmpty
          ? Center(
              child: Lottie.asset(AppLotties.noRequestsLottie),
            )
          :  ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: cubit.chats.length,
        itemBuilder: (context, index) {
          return MessageListTile(userChatModel: cubit.chats[index]);
        },
      ),
    );
  }
}

