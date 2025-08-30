import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/color.dart';
import '../themeCubit/theme_cubit.dart';

class ThemeToggle extends StatelessWidget {
  final double? size;
  final Color? iconColor;
  final Color? backgroundColor;

  const ThemeToggle({
    super.key,
    this.size,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDarkMode = context.read<ThemeCubit>().isDarkMode;

        return GestureDetector(
          onTap: () {
            context.read<ThemeCubit>().toggleTheme();
          },
          child: Container(
            width: size ?? 40.w,
            height: size ?? 40.w,
            decoration: BoxDecoration(
              color: backgroundColor ?? AppTheme.cardBackground,
              borderRadius: BorderRadius.circular(12.r),
              // border: Border.all(color: AppTheme.border, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: iconColor ?? AppTheme.text,
              size: (size ?? 40.w) * 0.6,
            ),
          ),
        );
      },
    );
  }
}

class ThemeToggleFloating extends StatelessWidget {
  final double? size;
  final Color? iconColor;
  final Color? backgroundColor;

  const ThemeToggleFloating({
    super.key,
    this.size,
    this.iconColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDarkMode = context.read<ThemeCubit>().isDarkMode;

        return FloatingActionButton(
          onPressed: () {
            context.read<ThemeCubit>().toggleTheme();
          },
          backgroundColor: backgroundColor ?? AppTheme.cardBackground,
          mini: true,
          child: Icon(
            isDarkMode ? Icons.light_mode : Icons.dark_mode,
            color: iconColor ?? AppTheme.text,
            size: (size ?? 24.w),
          ),
        );
      },
    );
  }
}
