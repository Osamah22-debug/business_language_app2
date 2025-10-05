// lib/main.dart
import 'package:flutter/material.dart';
import 'core/routes.dart'; // ✅ نستدعي ملف المسارات

void main() {
  runApp(const BusinessLanguageApp());
}

class BusinessLanguageApp extends StatelessWidget {
  const BusinessLanguageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Business Language',

      // ✅ البداية من صفحة تسجيل الدخول
      initialRoute: Routes.login,

      // ✅ المسارات كلها من ملف routes.dart
      routes: appRoutes,

      // (اختياري) للتعامل مع مسارات غير معرفة
      onGenerateRoute: onGenerateAppRoute,
    );
  }
}
