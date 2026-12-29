import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Poppins',

    // General colours
    scaffoldBackgroundColor: AppColor.background,
    primaryColor: AppColor.primary,

    colorScheme: const ColorScheme.dark(
      primary: AppColor.primary,
      onPrimary: AppColor.textPrimary,
      secondary: AppColor.primaryLight,
      surface: AppColor.surface,
    ),

    // General text styles
    textTheme: const TextTheme(
      headlineLarge: AppTextStyle.headingLarge,
      headlineMedium: AppTextStyle.headingMedium,
      headlineSmall: AppTextStyle.headingSmall,
      bodyLarge: AppTextStyle.bodyLarge,
      bodyMedium: AppTextStyle.bodyMedium,
      bodySmall: AppTextStyle.bodySmall,
      labelLarge: AppTextStyle.button,
      labelMedium: AppTextStyle.label,
    ),

    // App bar
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.background,
      foregroundColor: AppColor.textPrimary,
      elevation: 0,
      centerTitle: false,
    ),

    // Elevated buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.textPrimary,
        textStyle: AppTextStyle.button,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    ),

    // Text buttons
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primary,
        textStyle: AppTextStyle.button,
      ),
    ),

    // Text fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,

      labelStyle: const TextStyle(
        color: Colors.grey,
      ),

      hintStyle: const TextStyle(
        color: Colors.grey,
      ),

      prefixIconColor: Colors.grey,
      suffixIconColor: AppColor.primary,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColor.divider,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColor.primary,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColor.error,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColor.error,
          width: 1.5,
        ),
      ),
    ),
    // Icons
    iconTheme: const IconThemeData(
      color: AppColor.textSecondary,
    ),

    // Dividers
    dividerTheme: const DividerThemeData(
      color: AppColor.divider,
      thickness: 1,
    ),

    // Bottom navigation
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColor.surface,
      selectedItemColor: AppColor.primary,
      unselectedItemColor: AppColor.textMuted,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
  );
}
