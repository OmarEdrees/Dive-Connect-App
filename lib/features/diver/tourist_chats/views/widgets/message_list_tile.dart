import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/components/translate_text.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MessageListTile extends StatelessWidget {
  const MessageListTile({
    super.key,
    required this.userChatModel,
  });

  final UserChatModel userChatModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          onTap: () {
            context.pushNamed(RouteNames.chatScreen,
                arguments: userChatModel.toJson());
          },
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            radius: SizeConfig.width * 0.08,
            backgroundImage: NetworkImage(
              userChatModel.customer!.image,
            ),
          ),
          title: TranslateTextWidget(
            text: userChatModel.customer!.name,
            style: AppTextStyles.title18WhiteExtraBold,
          ),
          subtitle: TranslateTextWidget(
            text:
            userChatModel.messages!.isEmpty
                ? LocaleKeys.no_messages_yet.tr() // "No messages yet"
                : userChatModel.messages!.last.message,
            style: AppTextStyles.title16White70,
          ),
          trailing: Icon(CupertinoIcons.chat_bubble, color: Colors.white),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.3,
            vertical: SizeConfig.height * 0.005,
          ),
          child: const Divider(color: Colors.white54),
        ),
      ],
    );
  }
}
