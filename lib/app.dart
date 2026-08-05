import 'package:flutter/material.dart';
import 'package:fake_store_app/core/theme/app_theme.dart';
import 'package:fake_store_app/features/home/presentation/screens/home_screen.dart';

class FakeStoreApp extends StatelessWidget {
  const FakeStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fake Store',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
