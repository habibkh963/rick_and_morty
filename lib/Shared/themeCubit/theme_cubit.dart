import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../Data/local/cache_helper.dart';
import '../styles/color.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeInitial()) {
    _loadTheme();
  }

  static const String _themeKey = 'isDarkMode';

  Future<void> _loadTheme() async {
    try {
      final isDarkMode = CacheHelper.getData(key: _themeKey) ?? false;
      AppTheme.isDarkMode = isDarkMode;
      emit(ThemeLoaded(isDarkMode));
    } catch (e) {
      emit(ThemeError('Failed to load theme'));
    }
  }

  Future<void> toggleTheme() async {
    try {
      final newTheme = !AppTheme.isDarkMode;
      AppTheme.isDarkMode = newTheme;
      await CacheHelper.saveData(key: _themeKey, value: newTheme);
      emit(ThemeLoaded(newTheme));
    } catch (e) {
      emit(ThemeError('Failed to toggle theme'));
    }
  }

  Future<void> setTheme(bool isDarkMode) async {
    try {
      AppTheme.isDarkMode = isDarkMode;
      await CacheHelper.saveData(key: _themeKey, value: isDarkMode);
      emit(ThemeLoaded(isDarkMode));
    } catch (e) {
      emit(ThemeError('Failed to set theme'));
    }
  }

  bool get isDarkMode => AppTheme.isDarkMode;
}
