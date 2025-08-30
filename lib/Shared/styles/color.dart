import 'package:flutter/material.dart';

class AppColor {
  // Primary Colors
  static const Color appColor = Color.fromRGBO(15, 185, 10, 1);
  static const Color scondaryColor = Color.fromRGBO(37, 57, 0, 1);

  // Light Mode Colors
  static const Color lightBackground = Colors.white;
  static const Color lightSurface = Colors.white;
  static const Color lightText = Color.fromRGBO(0, 0, 0, 0.8);
  static const Color lightTextSecondary = Color.fromRGBO(0, 0, 0, 0.5);
  static const Color lightTextFieldBack = Color.fromRGBO(238, 238, 238, 1);
  static const Color lightCardBackground = Colors.white;
  static const Color lightBorder = Color.fromRGBO(238, 238, 238, 1);

  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkText = Colors.white;
  static const Color darkTextSecondary = Color.fromRGBO(255, 255, 255, 0.7);
  static const Color darkTextFieldBack = Color(0xFF2C2C2C);
  static const Color darkCardBackground = Color(0xFF2C2C2C);
  static const Color darkBorder = Color(0xFF404040);

  // Legacy colors for backward compatibility
  static const Color darkTextLegacy = Color.fromRGBO(0, 0, 0, 0.5);
  static const Color textFieldBack = Color.fromRGBO(238, 238, 238, 1);
  static const Color black = Color.fromRGBO(0, 0, 0, 0.8);
}

class AppTheme {
  static bool isDarkMode = false;

  static Color get background =>
      isDarkMode ? AppColor.darkBackground : AppColor.lightBackground;
  static Color get surface =>
      isDarkMode ? AppColor.darkSurface : AppColor.lightSurface;
  static Color get text => isDarkMode ? AppColor.darkText : AppColor.lightText;
  static Color get textSecondary =>
      isDarkMode ? AppColor.darkTextSecondary : AppColor.lightTextSecondary;
  static Color get textFieldBack =>
      isDarkMode ? AppColor.darkTextFieldBack : AppColor.lightTextFieldBack;
  static Color get cardBackground =>
      isDarkMode ? AppColor.darkCardBackground : AppColor.lightCardBackground;
  static Color get border =>
      isDarkMode ? AppColor.darkBorder : AppColor.lightBorder;
}
