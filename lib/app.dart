import 'package:flutter/material.dart';
import 'package:grove/core/routing/app_router.dart';
import 'package:grove/core/theme/app_theme.dart';

class GroveApp extends StatelessWidget {
  const GroveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Grove',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
