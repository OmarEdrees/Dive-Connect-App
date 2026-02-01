import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/app/view_models/language_cubit/language_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInAppBar extends StatefulWidget {
  const SignInAppBar({super.key});

  @override
  State<SignInAppBar> createState() => _SignInAppBarState();
}

class _SignInAppBarState extends State<SignInAppBar> {
  String selectedLanguage = "English";
  final Map<String, Locale> languages = {
    "English": Locale("en"),
    "العربية": Locale("ar"),
    "Français": Locale("fr"),
    "Español": Locale("es"),
    "Deutsch": Locale("de"), // الألمانية
    "Русский": Locale("ru"), // الروسية
    "Polski": Locale("pl"), // البولندية
    "Čeština": Locale("cs"), // التشيكية
  };

  // @override
  // Widget build(BuildContext context) {
  //   return BlocListener<LocalizationCubit, Locale>(
  //     listener: (context, locale) {
  //       // لما تتغير اللغة، هتحدث الواجهة
  //       setState(() {
  //         selectedLanguage = languages.keys.firstWhere(
  //           (key) => languages[key] == locale,
  //           orElse: () => "English",
  //         );
  //       });
  //     },
  //     child: Padding(
  //       padding: EdgeInsets.symmetric(
  //         horizontal: context.screenWidth * 0.02,
  //         vertical: context.screenHeight * 0.01,
  //       ),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           CustomIconButton(
  //             icon: Icons.arrow_back_ios_new_outlined,
  //             iconColor: Colors.white,
  //             onPressed: () => Navigator.pop(context),
  //           ),
  //           Row(
  //             children: [
  //               Text(
  //                 selectedLanguage,
  //                 style: AppTextStyles.title14Black400,
  //               ),
  //               const SizedBox(
  //                 height: 20,
  //                 child: VerticalDivider(
  //                   color: Colors.white,
  //                   width: 20,
  //                   thickness: 1.5,
  //                 ),
  //               ),
  //               DropdownButtonHideUnderline(
  //                 child: DropdownButton<String>(
  //                   value: selectedLanguage,
  //                   onChanged: (String? newValue) {
  //                     if (newValue != null) {
  //                       final locale =
  //                           languages[newValue]!; // تحويل الاسم إلى Locale
  //                       context
  //                           .read<LocalizationCubit>()
  //                           .changeLanguage(context, locale.languageCode);
  //                     }
  //                   },
  //                   items: languages.keys.map((String language) {
  //                     return DropdownMenuItem<String>(
  //                       value: language,
  //                       child: Text(language),
  //                     );
  //                   }).toList(),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale;
    String selectedLanguage = languages.keys.firstWhere(
      (key) => languages[key]!.languageCode == currentLocale.languageCode,
      orElse: () => "English",
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.02,
        vertical: context.screenHeight * 0.01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomIconButton(
            icon: Icons.arrow_back_ios_new_outlined,
            iconColor: Colors.white,
            onPressed: () => Navigator.pop(context),
          ),
          Row(
            children: [
              Text(
                selectedLanguage,
                style: AppTextStyles.title14Black400,
              ),
              const SizedBox(
                height: 20,
                child: VerticalDivider(
                  color: Colors.white,
                  width: 20,
                  thickness: 1.5,
                ),
              ),
              DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedLanguage,
                  onChanged: (String? newValue) async {
                    if (newValue != null) {
                      final locale = languages[newValue]!;
                      await context
                          .read<LocalizationCubit>()
                          .changeLanguage(context, locale.languageCode);
                    }
                  },
                  items: languages.keys.map((String language) {
                    return DropdownMenuItem<String>(
                      value: language,
                      child: Text(language),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
