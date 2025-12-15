import 'package:flutter/material.dart';

enum AppTheme {
  blueLight("Blue Light"),
  blueDark("Blue Dark"),
  redDark("Red Dark");

  const AppTheme(this.name);
  final String name;
}

final appThemeData = {
  AppTheme.blueLight: ThemeData(
    appBarTheme: const AppBarTheme(backgroundColor: Colors.blue),
    brightness: Brightness.light,
    primaryColor: Colors.blue,
  ),
  AppTheme.blueDark: ThemeData(
    appBarTheme: const AppBarTheme(backgroundColor: Colors.blue),
    brightness: Brightness.dark,
    primaryColor: Colors.blue.shade700,
  ),
  AppTheme.redDark: ThemeData(
    appBarTheme: const AppBarTheme(backgroundColor: Colors.red),
    brightness: Brightness.dark,
    primaryColor: Colors.red.shade700,
  ),
};
