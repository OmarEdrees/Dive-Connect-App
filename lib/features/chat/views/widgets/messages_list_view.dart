import 'package:chat_bubbles/bubbles/bubble_special_three.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/chat/models/message_model.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MessagesListView extends StatelessWidget {
  const MessagesListView({
    super.key,
    required this.messages,
  });
  final List<ChatMessage> messages;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          return BubbleSpecialThree(
              isSender: messages[index].id ==
                  getIt<SupabaseClient>().auth.currentUser!.id,
              text: messages[index].message,
              color: messages[index].id ==
                      getIt<SupabaseClient>().auth.currentUser!.id
                  ? AppColors.primaryColor
                  : Colors.black38,
              tail: true,
              textStyle:AppTextStyles.title18White);
        },
      ),
    );
  }
}
