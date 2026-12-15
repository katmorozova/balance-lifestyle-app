import 'package:balance_lifestyle/features/auth/screens/entrance_screen.dart';
import 'package:balance_lifestyle/features/home/screens/home_page.dart';
import 'package:balance_lifestyle/theme/app_colors.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Balance Lifestyle',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: AppColors.background,
        ),
      ),
      home: const EntranceScreen(),
      //home: const HomePage(),
    );
  }
}
