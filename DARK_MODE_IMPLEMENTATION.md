# Dark Mode Implementation

## Overview
This document outlines the dark mode implementation in the Rick and Morty Flutter app.

## Features Implemented

### 1. Theme Management
- **ThemeCubit**: Manages dark/light mode state with persistence
- **AppTheme Class**: Provides dynamic color access based on current theme
- **Theme Toggle Widgets**: Reusable components for theme switching

### 2. Color Scheme
- **Light Mode**: Clean white background with dark text
- **Dark Mode**: Dark background (#121212) with light text
- **Dynamic Colors**: All UI elements adapt to current theme

### 3. Theme Toggle Components
- **ThemeToggle**: Standard toggle button with customizable size and colors
- **ThemeToggleFloating**: Floating action button variant
- **Integration**: Added to home page and favorites screen

## Implementation Details

### Color System
```dart
class AppColor {
  // Light Mode Colors
  static const Color lightBackground = Colors.white;
  static const Color lightText = Color.fromRGBO(0, 0, 0, 0.8);
  static const Color lightTextFieldBack = Color.fromRGBO(238, 238, 238, 1);
  
  // Dark Mode Colors
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkText = Colors.white;
  static const Color darkTextFieldBack = Color(0xFF2C2C2C);
}

class AppTheme {
  static bool isDarkMode = false;
  
  static Color get background => isDarkMode ? AppColor.darkBackground : AppColor.lightBackground;
  static Color get text => isDarkMode ? AppColor.darkText : AppColor.lightText;
  // ... more dynamic getters
}
```

### Theme Cubit
```dart
class ThemeCubit extends Cubit<ThemeState> {
  Future<void> toggleTheme() async {
    final newTheme = !AppTheme.isDarkMode;
    AppTheme.isDarkMode = newTheme;
    await CacheHelper.saveData(key: _themeKey, value: newTheme);
    emit(ThemeLoaded(newTheme));
  }
}
```

### Theme Toggle Widget
```dart
class ThemeToggle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDarkMode = context.read<ThemeCubit>().isDarkMode;
        
        return GestureDetector(
          onTap: () => context.read<ThemeCubit>().toggleTheme(),
          child: Container(
            // ... styling
            child: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: AppTheme.text,
            ),
          ),
        );
      },
    );
  }
}
```

## Usage

### Adding Theme Toggle to Screens
```dart
// In AppBar actions
actions: [
  ThemeToggle(
    size: 35.w,
    iconColor: Colors.white,
    backgroundColor: Colors.transparent,
  ),
],

// Or as floating button
ThemeToggleFloating(
  size: 24.w,
  backgroundColor: AppTheme.cardBackground,
),
```

### Using Theme Colors
```dart
// Instead of hardcoded colors
Text(
  'Hello World',
  style: TextStyle(color: AppTheme.text),
),

Container(
  color: AppTheme.background,
  child: Text('Content'),
),
```

## Files Modified

### New Files Created:
- `lib/Shared/themeCubit/theme_cubit.dart` - Theme state management
- `lib/Shared/themeCubit/theme_state.dart` - Theme states
- `lib/Shared/Widget/theme_toggle.dart` - Theme toggle widgets
- `DARK_MODE_IMPLEMENTATION.md` - This documentation

### Files Modified:
- `lib/Shared/styles/color.dart` - Added theme-aware color system
- `lib/Shared/styles/Theme.dart` - Updated theme data for dark mode
- `lib/main.dart` - Integrated theme cubit and dynamic theme switching
- `lib/Features/bottomNavigation/Views/subScreen/Home_page_screen.dart` - Added theme toggle and updated colors
- `lib/Features/bottomNavigation/Views/subScreen/favorites_screen.dart` - Added theme toggle and updated colors

### Files Deleted:
- `lib/Shared/end_points.dart` - Unused file
- `lib/Shared/GeneratedIcon.dart` - Unused generated icons
- `lib/Shared/bloc_observer.dart` - Unused bloc observer

## Benefits

1. **User Experience**: Users can choose their preferred theme
2. **Accessibility**: Dark mode reduces eye strain in low-light conditions
3. **Modern Design**: Follows current design trends
4. **Persistence**: Theme preference is saved and restored
5. **Consistency**: All UI elements adapt to the selected theme
6. **Performance**: Efficient theme switching without app restart

## Future Enhancements

1. **System Theme**: Auto-follow system theme preference
2. **Custom Themes**: Allow users to create custom color schemes
3. **Animation**: Smooth transitions between themes
4. **More Components**: Extend theme support to all widgets
