import 'package:demo/feature/auth/view/login/login_menu.dart';
import 'package:demo/feature/auth/view/login/login_page.dart';
import 'package:demo/feature/auth/view/login/registration_view.dart';
import 'package:demo/feature/auth/view/onboarding/onboarding_screen.dart';
import 'package:demo/feature/auth/view/onboarding/splash_screen.dart';
import 'package:flutter/material.dart';
import 'routes_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());

      case RoutesName.onboarding:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());

      case RoutesName.loginMenu:
        return MaterialPageRoute(builder: (_) => LoginMenu());

      case RoutesName.login:
        return MaterialPageRoute(builder: (_) => LoginPage());

      case RoutesName.register:
        return MaterialPageRoute(builder: (_) => RegistrationView());

      // case RoutesName.home:
      // return MaterialPageRoute(builder: (_) => const HomePage());

      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                backgroundColor: Colors.black,
                body: Center(
                  child: Text(
                    'No route found for ${settings.name}',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
        );
    }
  }
}
