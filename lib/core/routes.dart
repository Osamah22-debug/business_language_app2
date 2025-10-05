// import 'package:flutter/material.dart';
// import '../screens/login/login_screen.dart';
// import '../screens/second/second_screen.dart';
// import '../screens/loading/loading_screen.dart';
// import '../screens/profile/profile_screen.dart'; // ✅ استدعاء البروفايل

// class Routes {
//   static const String login = '/login';
//   static const String loading = '/loading';
//   static const String second = '/second';
//   static const String profile = '/profile'; // ✅ جديد
// }

// final Map<String, WidgetBuilder> appRoutes = {
//   Routes.login: (context) => const LoginScreen(),
//   Routes.loading: (context) => const LoadingScreen(),
//   Routes.second: (context) => const SecondScreen(),
//   Routes.profile: (context) => const ProfileScreen(), // ✅ جديد
// };

// Route<dynamic>? onGenerateAppRoute(RouteSettings settings) {
//   switch (settings.name) {
//     case Routes.login:
//       return MaterialPageRoute(builder: (_) => const LoginScreen());
//     case Routes.loading:
//       return MaterialPageRoute(builder: (_) => const LoadingScreen());
//     case Routes.second:
//       return MaterialPageRoute(builder: (_) => const SecondScreen());
//     case Routes.profile: // ✅ جديد
//       return MaterialPageRoute(builder: (_) => const ProfileScreen());
//     default:
//       return MaterialPageRoute(
//         builder: (_) => const Scaffold(
//           body: Center(child: Text('الصفحة غير موجودة')),
//         ),
//       );
//   }
// }
import 'package:business_language_app2/screens/available/available_courses_screen.dart';
import 'package:flutter/material.dart';
import '../screens/login/login_screen.dart';
import '../screens/second/second_screen.dart';
import '../screens/loading/loading_screen.dart';
import '../screens/profile/profile_screen.dart';
// ignore: unused_import, duplicate_import
import '../screens/available/available_courses_screen.dart'; // ✅ جديد

class Routes {
  static const String login = '/login';
  static const String loading = '/loading';
  static const String second = '/second';
  static const String profile = '/profile';
  static const String availableCourses = '/availableCourses'; // ✅ جديد
}

final Map<String, WidgetBuilder> appRoutes = {
  Routes.login: (context) => const LoginScreen(),
  Routes.loading: (context) => const LoadingScreen(),
  Routes.second: (context) => const SecondScreen(),
  Routes.profile: (context) => const ProfileScreen(),
  Routes.availableCourses: (context) => const AvailableCoursesScreen(), // ✅ جديد
};

Route<dynamic>? onGenerateAppRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.login:
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    case Routes.loading:
      return MaterialPageRoute(builder: (_) => const LoadingScreen());
    case Routes.second:
      return MaterialPageRoute(builder: (_) => const SecondScreen());
    case Routes.profile:
      return MaterialPageRoute(builder: (_) => const ProfileScreen());
    case Routes.availableCourses: // ✅ جديد
      return MaterialPageRoute(builder: (_) => const AvailableCoursesScreen());
    default:
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('الصفحة غير موجودة')),
        ),
      );
  }
}
