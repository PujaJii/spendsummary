import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:spendsummary/screens/splash_screen.dart';
import 'package:spendsummary/utils/appcolors.dart';

import 'screens/spend_summary_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spend Summary',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor:
        AppColors.scaffoldBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
        ),
      ),
      home: SplashScreen(),
    );
  }
}
