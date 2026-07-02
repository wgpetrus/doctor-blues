import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_routes.dart';
import 'app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Doctor Blues',
      theme: AppTheme.light,
      initialRoute: AppRoutes.initial,
      getPages: AppRoutes.pages,
    );
  }
}
