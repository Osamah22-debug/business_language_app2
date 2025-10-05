import 'package:flutter/material.dart';

// إعداد الثيم (Theme) لتوحيد شكل التطبيق
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.blue, // اللون الأساسي
    fontFamily: "Arial",        // الخط الافتراضي
    scaffoldBackgroundColor: Colors.grey[100], // خلفية الصفحات
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue, // لون شريط العنوان
      foregroundColor: Colors.white, // لون النصوص والأيقونات فيه
      elevation: 0, // بدون ظل
    ),
  );
}
