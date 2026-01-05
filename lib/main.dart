import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/martyrology_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const RomanMartyrologyApp());
}

class RomanMartyrologyApp extends StatelessWidget {
  const RomanMartyrologyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roman Martyrology',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.system, // respect system setting
      home: const MartyrologyScreen(),
    );
  }
}
