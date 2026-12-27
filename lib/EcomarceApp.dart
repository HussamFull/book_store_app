import 'package:book_store_app/core/routing/app_router.dart';
import 'package:book_store_app/core/routing/routes.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class EcomarceApp extends StatelessWidget {
  final String? token;

  const EcomarceApp({super.key, this.token});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),

      minTextAdapt: true,
      // Set splitScreenMode to true to enable split-screen modeتقيسيم الشاشة
      splitScreenMode: true,

      child: MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        onGenerateRoute: AppRouter.GenerateRoute,

        initialRoute: startRoute(token),

        title: 'Bookia Ecomarce App',
        debugShowCheckedModeBanner: false,
        // Add other properties and configurations for your app here
      ),
    );
  }

  String startRoute(String? token) {
    if (token == null || token.isEmpty) {
      return Routes.onBoardingScreen; // Navigate to on-boarding screen if token is null or empty
    } else {
      return Routes.homeScreen; // Navigate to home screen if token exists
    }
  }
}
