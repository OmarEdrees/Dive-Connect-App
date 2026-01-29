import 'package:dive_connect/core/helper/launch_link.dart';
import 'package:dive_connect/features/tourist/help/models/contact_model.dart';
import 'package:dive_connect/features/tourist/help/models/faq_model.dart';
import 'package:dive_connect/features/tourist/home/models/nav_bar_item_model.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/trips_screen_body.dart';
import 'package:dive_connect/features/tourist/my_chats/views/widgets/my_chats_screen_body.dart';
import 'package:dive_connect/features/tourist/my_trip_requests/views/widgets/my_trip_requests_screen_body.dart';
import 'package:dive_connect/features/tourist/profile/views/widgets/profile_screen_body.dart';
import 'package:dive_connect/features/tourist/settings/models/language_option_model.dart';
import 'package:dive_connect/features/tourist/sos/views/widgets/sos_screen_body.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AppConstants {
  static String seeOnboardingScreen = "seeOnboardingScreen";
  static String acceptedDisclaimer = "acceptedDisclaimer";
  static List<ContactModel> contacts = [
    ContactModel(
        icon: FontAwesomeIcons.whatsapp,
        label: LocaleKeys.contact_whatsapp.tr(),
        onTap: () async {
          await launchUrlSocialMedia(
              url: Uri.parse('https://wa.me/+201225084331'));
        }),
    ContactModel(
        icon: FontAwesomeIcons.facebook,
        label: LocaleKeys.contact_facebook.tr(),
        onTap: () async {
          await launchUrlSocialMedia(
              url: Uri.parse(
                  'https://www.facebook.com/ILearnCodeAcademy?locale=ar_AR'));
        }),
    ContactModel(
        icon: FontAwesomeIcons.instagram,
        label: LocaleKeys.contact_instagram.tr(),
        onTap: () async {
          await launchUrlSocialMedia(
              url: Uri.parse('https://www.instagram.com/ilc.soft/'));
        }),
  ];

  static List<FaqModel> faqs = [
    FaqModel(
        question: LocaleKeys.faq1_question.tr(),
        answer: LocaleKeys.faq1_answer.tr()),
    FaqModel(
        question: LocaleKeys.faq2_question.tr(),
        answer: LocaleKeys.faq2_answer.tr()),
    FaqModel(
        question: LocaleKeys.faq3_question.tr(),
        answer: LocaleKeys.faq3_answer.tr()),
    FaqModel(
        question: LocaleKeys.faq4_question.tr(),
        answer: LocaleKeys.faq4_answer.tr()),
    FaqModel(
        question: LocaleKeys.faq5_question.tr(),
        answer: LocaleKeys.faq5_answer.tr()),
  ];
  static final List<LanguageOptionModel> languages = [
    LanguageOptionModel(
      flag: "🇪🇬",
      language: LocaleKeys.language_arabic.tr(),
      locale: const Locale('ar'),
    ),
    LanguageOptionModel(
      flag: "🇬🇧",
      language: LocaleKeys.language_english.tr(),
      locale: const Locale('en'),
    ),
    LanguageOptionModel(
      flag: "🇩🇪",
      language: LocaleKeys.language_german.tr(),
      locale: const Locale('de'),
    ),
    LanguageOptionModel(
      flag: "🇫🇷",
      language: LocaleKeys.language_french.tr(),
      locale: const Locale('fr'),
    ),
    LanguageOptionModel(
      flag: "🇷🇺",
      language: LocaleKeys.language_russian.tr(),
      locale: const Locale('ru'),
    ),
    LanguageOptionModel(
      flag: "🇵🇱",
      language: LocaleKeys.language_polish.tr(),
      locale: const Locale('pl'),
    ),
    LanguageOptionModel(
      flag: "🇨🇿",
      language: LocaleKeys.language_czech.tr(),
      locale: const Locale('cs'),
    ),
  ];
  // tourist screens
  static const List<Widget> touristScreens = [
    TripsScreenBody(),
    MyChatsScreenBody(),
    SosScreenBody(),
    MyTripRequestsScreenBody(),
    ProfileScreenBody(),
  ];
  // tourist nav bar items
  static List<NavBarItemModel> touristBottomNavigationBarItems = [
    NavBarItemModel(
      icon: Icons.home,
      label: LocaleKeys.home.tr(),
      index: 0,
    ),
    NavBarItemModel(
      icon: CupertinoIcons.chat_bubble_text_fill,
      label: LocaleKeys.messages.tr(),
      index: 1,
    ),
    NavBarItemModel(
      icon: Icons.local_hospital_rounded,
      label: LocaleKeys.emergency.tr(),
      index: 2,
    ),
    NavBarItemModel(
      icon: Icons.scuba_diving,
      label: LocaleKeys.trips.tr(),
      index: 3,
    ),
    NavBarItemModel(
      icon: Icons.person,
      label: LocaleKeys.profile.tr(),
      index: 4,
    ),
  ];
}
