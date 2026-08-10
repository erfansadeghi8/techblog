import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:techblog/binding.dart';
import 'package:techblog/core/router/app_pages.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/them/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: SplaceScreenBinding(),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,

      title: 'Localizations Sample App',
      locale: Locale('fa'),
      fallbackLocale: Locale('fa'),

      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: [Locale('fa')],

      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
    );
  }
}
