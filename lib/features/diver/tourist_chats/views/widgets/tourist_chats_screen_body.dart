import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/diver/tourist_chats/veiw_models/cubit/get_customer_chats_cubit.dart';
import 'package:dive_connect/features/diver/tourist_chats/views/widgets/messages_list_view.dart';
import 'package:dive_connect/features/diver/tourist_chats/views/widgets/search_bar.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_failure_message.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/loading_lottie.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TouristChatsScreenBody extends StatelessWidget {
  const TouristChatsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetCustomerChatsCubit(),
      child: BlocBuilder<GetCustomerChatsCubit, GetCustomerChatsState>(
        builder: (context, state) {
          var cubit = context.read<GetCustomerChatsCubit>();
          if (state is GetCustomerChatsLoading) {
            return  LoadingLottie();
          }
          if (state is GetCustomerChatsFailure) {
            return CustomFailureMesage(errorMessage: state.message);
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: SizeConfig.height * 0.01),
              Center(
                child: Text(
                 LocaleKeys.messages.tr(), // "Messages",
                  style: AppTextStyles.title24WhiteExtraBold,
                ),
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              TouristChatsSearchBar(),
              SizedBox(height: SizeConfig.height * 0.02),
              MessagesListView(cubit: cubit),
            ],
          );
        },
      ),
    );
  }
}

