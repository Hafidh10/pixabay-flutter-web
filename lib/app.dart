import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/templates/site_layout.dart';
import 'package:responsive_pixabay_flutter_web_app/features/routes/app_routes.dart';
import 'package:responsive_pixabay_flutter_web_app/features/routes/routes.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsive Pixabay Flutter Web App',
      themeMode: ThemeMode.system,
      theme: SkiiveTheme.lightTheme,
      darkTheme: SkiiveTheme.darkTheme,
      getPages: AppRoute.pages,
      initialRoute: Routes.dashboard,
      unknownRoute: GetPage(
        name: '/page-not-found',
        page: () => Scaffold(
          body: const Center(child: Text('Page not found')),
        ),
      ),
    );
  }
}
