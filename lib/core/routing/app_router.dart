import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:goldy/core/routing/routes.dart';

import '../../features/gold/presentation/screens/gold_screen.dart';
import '../../features/silver/presentation/screens/silver_screen.dart';
import '../presentation/home_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return HomeScreen();
          },
        );
      case AppRoutes.goldScreen:
        return MaterialPageRoute(
          builder: (context) {
            return GoldScreen();
          },
        );

      case AppRoutes.silverScreen:
        return MaterialPageRoute(
          builder: (context) {
            return SilverScreen();
          },
        );
      default:
        return MaterialPageRoute(
          builder: (context) {
            return Scaffold(body: Center(child: Text("No Route Defined")));
          },
        );
    }
  }
}
