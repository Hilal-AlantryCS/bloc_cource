import 'package:bloc/bloc.dart';
import 'package:bloc_course/core/hive_repository/hive_repository.dart';
import 'package:flutter/material.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<ChangeLocaleState> {
  LocaleCubit() : super(ChangeLocaleState(locale: const Locale('ar')));

  Future<void> getSavedLanguage() async {
    final String cachedLanguageCode = await HiveRepository().getAppLanguage();

    emit(ChangeLocaleState(locale: Locale(cachedLanguageCode)));
  }

  Future<void> changeLanguageCode(String languageCode) async {
    HiveRepository().setAppLanguage(languageCode);
    emit(ChangeLocaleState(locale: Locale(languageCode)));
  }
}
