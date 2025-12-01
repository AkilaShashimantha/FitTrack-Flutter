import 'package:flutter/material.dart';
import 'theme/app_colors.dart';
import 'screens/splash_screen.dart';

import 'services/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeService().loadTheme();
  runApp(const FitTrackApp());
}

/// Main Application Widget
class FitTrackApp extends StatelessWidget {
  const FitTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ThemeService(),
      builder: (context, child) {
        return MaterialApp(
          title: 'Fit Track',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: AppColors.lightBackground,
            primaryColor: AppColors.neonCyan,
            colorScheme: const ColorScheme.light(
              primary: AppColors.neonCyan,
              secondary: AppColors.galaxyPurple,
              surface: AppColors.lightSurface,
            ),
            fontFamily: 'Roboto',
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.deepSpaceBlack,
            primaryColor: AppColors.neonCyan,
            colorScheme: const ColorScheme.dark(
              primary: AppColors.neonCyan,
              secondary: AppColors.galaxyPurple,
              surface: AppColors.surfaceColor,
            ),
            fontFamily: 'Roboto',
            useMaterial3: true,
          ),
          themeMode: ThemeService().isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const SplashScreen(),
        );
      },
    );
  }
}
