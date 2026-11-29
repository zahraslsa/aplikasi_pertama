import 'dart:async';

import 'package:flutter/material.dart';

import 'data/codify_settings.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const CodifyApp());
}

class CodifyApp extends StatefulWidget {
  const CodifyApp({super.key});

  @override
  State<CodifyApp> createState() => _CodifyAppState();
}

class _CodifyAppState extends State<CodifyApp> {
  final CodifySettingsController _settings = CodifySettingsController.instance;

  @override
  void initState() {
    super.initState();
    unawaited(_settings.load());
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _settings,
      builder: (context, _) {
        AppColors.useDarkMode = _settings.themeMode == ThemeMode.dark;
        return MaterialApp(
          title: 'CODIFY',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _settings.themeMode,
          home: const CodifySplashScreen(),
        );
      },
    );
  }
}
