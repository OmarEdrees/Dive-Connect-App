import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocalizationCubit extends Cubit<Locale> {
  LocalizationCubit() : super(const Locale('en')) {
    _loadSavedLocale();
  }

  final CacheHelper _cacheHelper = getIt<CacheHelper>();

  void _loadSavedLocale() {
    final savedLocale = _cacheHelper.getAppLocale();
    if (savedLocale != null) {
      emit(savedLocale);
    }
  }

  Future<void> changeLanguage(BuildContext context, String languageCode) async {
    final newLocale = Locale(languageCode);
    await context.setLocale(newLocale);
    await _cacheHelper.saveAppLocale(newLocale);
    emit(newLocale);
  }
}
