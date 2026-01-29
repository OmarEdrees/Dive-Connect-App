import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/chat/view_models/cubit/chat_cubit.dart';
import 'package:dive_connect/features/chat/views/widgets/chat_screen_body.dart';
import 'package:dive_connect/features/diver/tourist_chats/models/customer_chat_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
    var customerChatModel = UserChatModel.fromJson(arguments);
    return BlocProvider(
      create: (context) => ChatCubit(customerChatModel: customerChatModel),
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatFailed) {
            // return Scaffold(body: CustomFailureMesage(errorMessage: state.error));
          }
          if (state is ChatLoading) {
            // return Scaffold(body: CustomLoading());
          }
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.thirdColor,
              foregroundColor: Colors.white,
              titleSpacing: 0,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                      backgroundImage:
                          NetworkImage(customerChatModel.customer!.image),
                      radius: SizeConfig.width * 0.05),
                  SizedBox(width: SizeConfig.width * 0.02),
                  Text(customerChatModel.customer!.name,
                      style: AppTextStyles.title20WhiteW500),
                ],
              ),
              actions: [
                CustomIconButton(
                  icon: Icons.call,
                 size:  SizeConfig.width * 0.06,
                  onPressed: () {
                    // showToast("Comming soon");
                  },
                ),
                CustomIconButton(
                    icon: Icons.video_call,
                    size: SizeConfig.width * 0.08,
                    onPressed: () {
                      // showToast("Comming soon");
                    }),
                SizedBox(width: SizeConfig.width * 0.02),
              ],
            ),
            body: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.04,
                  vertical: SizeConfig.height * 0.01,
                ),
                decoration:  BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImages.homeBackgroundImage),
                    fit: BoxFit.cover,
                  ),
                ),
                child: ChatScrrenBody(chatId: customerChatModel.id)),
          );
        },
      ),
    );
  }
}
