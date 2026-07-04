import 'package:flutter/material.dart';

class ThemeCustom {
  static ThemeData lightTheme = ThemeData.light().copyWith(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.white)),
  );
}
