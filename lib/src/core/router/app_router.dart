import 'package:auth_with_strapi/src/core/router/app_routes.dart';
import 'package:auth_with_strapi/src/features/auth/login/presentation/screen/login_screen.dart';
import 'package:auth_with_strapi/src/features/auth/onboarding/screen/onboarding_screen.dart';
import 'package:auth_with_strapi/src/features/auth/register/presentation/screen/register_screen.dart';
import 'package:auth_with_strapi/src/features/dashboard/profile/presentation/screen/profile_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (context) => OnboardingScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (context) => ProfileScreen());
      default:
        return MaterialPageRoute(builder: (context) => NoPageFound());
    }
  }
}

class NoPageFound extends StatelessWidget {
  const NoPageFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('404 Page not found')));
  }
}