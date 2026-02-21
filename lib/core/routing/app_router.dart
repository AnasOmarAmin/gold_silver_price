import 'package:flutter/material.dart';

import '../../features/gold/presentation/screens/gold_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/silver/presentation/screens/silver_screen.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case AppRoutes.gold:
        return MaterialPageRoute(
          builder: (_) => const GoldScreen(),
          settings: settings,
        );
      case AppRoutes.silver:
        return MaterialPageRoute(
          builder: (_) => const SilverScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
    }
  }
}
