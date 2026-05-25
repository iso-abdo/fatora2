import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';

import 'features/splash/splash_page.dart';

void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      locale: const Locale('ar'),

      theme: AppTheme.darkTheme,

      home: const Directionality(

        textDirection: TextDirection.rtl,

        child: SplashPage(),
      ),
    );
  }
}