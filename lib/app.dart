import 'package:flutter/material.dart';
import 'core/theme/colors.dart';
import 'presentation/pages/menu_home.dart';
import 'presentation/widgets/orientation_warning.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejemplos Scroll Flutter',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
      ),
      home: const OrientationWarning(child: MenuHome()),
    );
  }
}
