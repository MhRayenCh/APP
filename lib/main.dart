import 'package:flutter/material.dart';
import 'Controllers/navigation_shell.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Santé+',
      theme: buildAppTheme(),
      home: const NavigationShell(),
    );
  }
}
