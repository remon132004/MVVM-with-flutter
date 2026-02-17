import 'package:flutter/material.dart';
import 'package:goldy/core/routing/routes.dart';

import 'core/networking/dio_helper.dart';
import 'core/routing/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DioHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.dark,
      ),
      initialRoute:AppRoutes.homeScreen,
      onGenerateRoute:AppRouter().generateRoute,
    );
  }
}

