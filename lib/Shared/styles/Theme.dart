import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Text_styles.dart';
import 'color.dart';

ThemeData appTheme({bool isDarkMode = false}) => ThemeData(
  brightness: isDarkMode ? Brightness.dark : Brightness.light,
  colorScheme:
      isDarkMode
          ? const ColorScheme.dark(
            primary: AppColor.appColor,
            onPrimary: Colors.white,
            onSurface: AppColor.darkText,
            background: AppColor.darkBackground,
            onBackground: AppColor.darkText,
            surface: AppColor.darkSurface,
            onSurfaceVariant: AppColor.darkTextSecondary,
          )
          : const ColorScheme.light(
            primary: AppColor.appColor,
            onPrimary: Colors.white,
            onSurface: AppColor.lightText,
            background: AppColor.lightBackground,
            onBackground: AppColor.lightText,
            surface: AppColor.lightSurface,
            onSurfaceVariant: AppColor.lightTextSecondary,
          ),
  fontFamily: "Almarai",
  datePickerTheme: DatePickerThemeData(
    headerBackgroundColor: Colors.white,
    todayForegroundColor: MaterialStateColor.resolveWith(
      (states) => AppColor.textFieldBack,
    ),
    todayBorder: BorderSide.none,
    // dayBackgroundColor: MaterialStateColor.resolveWith(
    //         (states) => AppColor.goldColorApp),
    confirmButtonStyle: ButtonStyle(
      foregroundColor: MaterialStateColor.resolveWith(
        (states) => AppColor.appColor,
      ),
    ),
    cancelButtonStyle: ButtonStyle(
      foregroundColor: MaterialStateColor.resolveWith(
        (states) => AppColor.black,
      ),
    ),
    dayOverlayColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    rangeSelectionOverlayColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    rangePickerShadowColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    rangePickerHeaderBackgroundColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    rangePickerHeaderForegroundColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    shadowColor: MaterialStateColor.resolveWith((states) => AppColor.appColor),
    rangePickerSurfaceTintColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    surfaceTintColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    yearBackgroundColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    rangeSelectionBackgroundColor: AppColor.appColor,
    rangePickerBackgroundColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
    todayBackgroundColor: MaterialStateColor.resolveWith(
      (states) => AppColor.appColor,
    ),
  ),
  dataTableTheme: DataTableThemeData(
    dataRowColor: MaterialStateColor.resolveWith((states) => AppColor.black),
  ),
  primaryColorDark: AppColor.appColor,
  timePickerTheme: TimePickerThemeData(
    backgroundColor: Colors.white,
    cancelButtonStyle: ButtonStyle(
      foregroundColor: MaterialStateColor.resolveWith(
        (states) => AppColor.black,
      ),
    ),
    confirmButtonStyle: ButtonStyle(
      foregroundColor: MaterialStateColor.resolveWith(
        (states) => AppColor.appColor,
      ),
    ),
    dialBackgroundColor: Colors.white, // Background color of the dial
    dialHandColor: AppColor.appColor, // Color of the dial hand
    dialTextColor: MaterialStateColor.resolveWith(
      (states) =>
          states.contains(MaterialState.selected)
              ? Colors.white
              : Colors.black, // Color of the dial text
    ),
  ),
);

InputDecorationTheme inputTheme({bool isDarkMode = false}) {
  return InputDecorationTheme(
    constraints: BoxConstraints(maxHeight: 47.h, maxWidth: 340.w),

    hintStyle: customStyle(AppColor.appColor, 9.sp, FontWeight.normal),

    errorStyle: customStyle(Colors.red, 9.sp, FontWeight.normal),
    contentPadding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 10.w),

    filled: true,

    fillColor:
        isDarkMode
            ? AppColor.darkTextFieldBack.withOpacity(0.5)
            : AppColor.lightTextFieldBack.withOpacity(0.5),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15.r),
      borderSide: BorderSide(
        color:
            isDarkMode
                ? AppColor.darkTextFieldBack.withOpacity(0.5)
                : AppColor.lightTextFieldBack.withOpacity(0.5),
      ),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(
        color:
            isDarkMode
                ? AppColor.darkTextFieldBack.withOpacity(0.5)
                : AppColor.lightTextFieldBack.withOpacity(0.5),
      ),
      borderRadius: BorderRadius.circular(15.r),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15.r),
      borderSide: const BorderSide(color: AppColor.scondaryColor),
    ),
  );
}

InputDecoration inputThemeForAddList() {
  return InputDecoration(
    constraints: BoxConstraints(maxHeight: 45.h, maxWidth: 340.w),

    hintStyle: customStyle(Colors.white, 15.sp, FontWeight.normal),

    errorStyle: customStyle(Colors.red, 9.sp, FontWeight.normal),
    contentPadding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 10.w),

    // constraints: BoxConstraints(
    //   maxHeight: 60.w,
    //   maxWidth: 340.w,
    // ),
    filled: true,

    //   focusColor: AppColors.orange,
    fillColor: AppColor.textFieldBack.withOpacity(0.5),
    //  iconColor: AppColors.orange,
    //  labelStyle: TextStyle(color: AppColors.orange),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(color: AppColor.appColor),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.appColor),
      borderRadius: BorderRadius.circular(10.r),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: const BorderSide(color: AppColor.appColor),
    ),
  );
}

InputDecorationTheme inputThemeForSearch() {
  return InputDecorationTheme(
    constraints: BoxConstraints(maxHeight: 55.h, maxWidth: 340.w),

    hintStyle: customStyle(AppColor.appColor, 15.sp, FontWeight.normal),

    errorStyle: customStyle(Colors.red, 9.sp, FontWeight.normal),
    contentPadding: EdgeInsets.symmetric(vertical: 3.w, horizontal: 10.w),

    // constraints: BoxConstraints(
    //   maxHeight: 60.w,
    //   maxWidth: 340.w,
    // ),
    filled: true,

    //   focusColor: AppColors.orange,
    fillColor: Colors.white,
    //  iconColor: AppColors.orange,
    //  labelStyle: TextStyle(color: AppColors.orange),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(11.r),
      borderSide: BorderSide(color: AppColor.scondaryColor),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: AppColor.scondaryColor),
      borderRadius: BorderRadius.circular(11.r),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(11.r),
      borderSide: const BorderSide(color: AppColor.scondaryColor),
    ),
  );
}
