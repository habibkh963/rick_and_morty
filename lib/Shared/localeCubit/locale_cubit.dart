import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Features/Splash/Views/splash_screen.dart';
import '../Data/local/cache_helper.dart';
import '../Function/Animated_navigator.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<ChangeLocaleState> {
  LocaleCubit() : super(ChangeLocaleState(locale: const Locale('en'))) {
    lang = CacheHelper.getData(key: 'locale');
  }
  String lang = 'ar';
  static LocaleCubit get(context) => BlocProvider.of(context);

  Future<void> getSavedLanguage() async {
    final String cachedLanguageCode = await CacheHelper.getData(key: 'locale');
    emit(ChangeLocaleState(locale: Locale(cachedLanguageCode)));
  }

  Future<void> changeLanguage(context) async {
    await CacheHelper.saveData(key: 'locale', value: lang);

    emit(ChangeLocaleState(locale: Locale(lang)));
    animatedNaveAndReplaceAll(context, SplashScreen());
  }
}
