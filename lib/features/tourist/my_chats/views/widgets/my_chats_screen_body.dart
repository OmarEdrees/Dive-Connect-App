import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/my_chats/view_models/cubit/get_my_chats_cubit.dart';
import 'package:dive_connect/features/tourist/my_chats/views/widgets/active_now_list_view.dart';
import 'package:dive_connect/features/tourist/my_chats/views/widgets/messages_list_view.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class MyChatsScreenBody extends StatelessWidget {
  const MyChatsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.03,
        ),
        child: BlocProvider(
          create: (context) => GetMyChatsCubit(),
          child: BlocBuilder<GetMyChatsCubit, GetMyChatsState>(
            builder: (context, state) {
              if (state is GetMyChatsLoading) {
                return Lottie.asset(AppLotties.loadingLottie);
              }
              var cubit = context.read<GetMyChatsCubit>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: context.screenHeight * 0.01),
                  Center(
                    child: Text(
                    LocaleKeys.messages.tr(),
                      style: AppTextStyles.title24WhiteExtraBold,
                    ),
                  ),
                  SizedBox(height: context.screenHeight * 0.02),
                  SizedBox(height: context.screenHeight * 0.02),
                  Text(LocaleKeys.active_now.tr(),                      style: AppTextStyles.title20WhiteColorW700),
                  SizedBox(height: context.screenHeight * 0.01),
                  ActiveNowListView(),
                  SizedBox(height: context.screenHeight * 0.02),
                  Text(LocaleKeys.messages.tr(), style: AppTextStyles.title20WhiteColorW700),
                  MessagesListView(
                    chats: cubit.chats,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
