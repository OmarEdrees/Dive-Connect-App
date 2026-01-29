import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/custom_app_bar.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/payment_methods/views/widgets/payment_method_card.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class PaymentMethodsScreenBody extends StatelessWidget {
  const PaymentMethodsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
            vertical: SizeConfig.height * 0.01,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(title: LocaleKeys.payment_method.tr()),
              SizedBox(height: SizeConfig.height * 0.02),
              Lottie.asset(AppLotties.paymentMethodLottie,
                  height: SizeConfig.height * 0.4, width: SizeConfig.width),
              SizedBox(height: SizeConfig.height * 0.02),
              PaymentMethodCard(
                title: LocaleKeys.payment_method_paypal_title.tr(),
                subtitle: LocaleKeys.payment_method_paypal_subtitle.tr(),
                imageUrl:
                    'https://upload.wikimedia.org/wikipedia/commons/a/a4/Paypal_2014_logo.png',
              ),
              SizedBox(height: SizeConfig.height * 0.01),
              PaymentMethodCard(
                title: LocaleKeys.payment_method_card_title.tr(),
                subtitle: LocaleKeys.payment_method_card_subtitle.tr(),
                imageUrl:
                    'https://upload.wikimedia.org/wikipedia/commons/4/41/Visa_Logo.png',
              ),
            ],
          ),
        ),
      ),
    );
  }
}