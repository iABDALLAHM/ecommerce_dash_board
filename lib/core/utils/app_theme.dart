import 'package:ecommerce_dash_board/constants.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static const _seedColor = Color(0xFF059669);

  static final ThemeData lightTheme = ThemeData(
    textTheme: TextTheme(
      headlineMedium: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 11, fontWeight: FontWeight.w400),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
      labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
    ),
    fontFamily: kFontFamily,
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.light,
      seedColor: _seedColor,
      primary: Color(0xff059669),
      onPrimary: Color(0xffFFFFFF),
      primaryContainer: Color(0xffD1FAE5),
      onPrimaryContainer: Color(0xFF065F46),
      surface: Color(0xffFFFFFF),
      surfaceContainerLowest: Color(0xffF8FAFC),
      surfaceContainer: Color(0xffF1F5F9),
      onSurface: Color(0xff0F172A),
      onSurfaceVariant: Color(0xff64748B),
      outline: Color(0xffCBD5E1),
      outlineVariant: Color(0xffE2E8F0),
      error: Color(0xffF43F5E),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0xFFFFF1F2),
      onErrorContainer: Color(0xFFE11D48),
    ),
    extensions: [AppColors.light],
  );

  static final ThemeData darkTheme = ThemeData(
    fontFamily: kFontFamily,
    textTheme: TextTheme(
     headlineMedium: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
      bodyMedium: TextStyle(fontSize: 11, fontWeight: FontWeight.w400),
      bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
      labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
    ),
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: _seedColor,
      primary: Color(0xff059669),
      onPrimary: Color(0xffFFFFFF),
      primaryContainer: Color(0xff064E3B),
      onPrimaryContainer: Color(0xFF34D399),
      surface: Color(0xff0F172A),
      surfaceContainerLowest: Color(0xff1E293B),
      surfaceContainer: Color(0xFF0F172A).withValues(alpha: 0.80),
      onSurface: Color(0xffF8FAFC),
      onSurfaceVariant: Color(0xff94A3B8),
      outline: Color(0xff475569),
      outlineVariant: Color(0xff334155),
      error: Color(0xffF43F5E),
      onError: Color(0xFFFFFFFF),
      errorContainer: Color(0x1AF43F5E),
      onErrorContainer: Color(0xFFFB7185),
    ),
    extensions: [AppColors.dark],
  );
}
