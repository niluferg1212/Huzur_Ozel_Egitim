import 'package:flutter/material.dart';

// Uygulamanın renkleri (lacivert ve açık mavi)
const Color huzurNavy = Color(0xFF1F3A5F);
const Color huzurLightBlue = Color(0xFF8EC5E8);
const Color huzurTint = Color(0xFFD6EAF8);
const Color huzurBackground = Color(0xFFF3F8FC);

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: huzurNavy, primary: huzurNavy),
    scaffoldBackgroundColor: huzurBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: huzurNavy,
      foregroundColor: Colors.white,
    ),
  );
}
