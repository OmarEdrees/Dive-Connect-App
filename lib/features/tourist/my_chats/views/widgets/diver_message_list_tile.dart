import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DiverMessageListTile extends StatelessWidget {
  const DiverMessageListTile({
    super.key,
    required this.userChatModel,
  });
  final UserChatModel userChatModel;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        context.pushNamed(RouteNames.chatScreen,
            arguments: userChatModel.toJson());
      },
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: context.screenWidth * 0.08,
        backgroundImage: NetworkImage(
          userChatModel.customer!.image,
        ),
      ),
      title: Text(
        userChatModel.customer?.name ?? LocaleKeys.unknown.tr(),
        style: AppTextStyles.title18WhiteExtraBold,
      ),
      subtitle: Text(
        userChatModel.messages!.isEmpty
            ? LocaleKeys.no_messages_yet.tr()
            : userChatModel.messages?.last.message ?? "",
        style: AppTextStyles.title16White,
      ),
      trailing: Icon(CupertinoIcons.chat_bubble, color: Colors.white),
    );
  }
}
