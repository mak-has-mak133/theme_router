import 'package:flutter/material.dart';

class MyAppTheme {
  static final _darkColorSchem = ColorScheme.fromSeed(
    seedColor: Colors.grey,
    brightness: Brightness.dark,
  );
  static final _lightColorSchem = ColorScheme.fromSeed(
    seedColor: Colors.grey,
    brightness: Brightness.light,
  );
  static final lightTheme = ThemeData(
    colorScheme: _lightColorSchem,
    appBarTheme: AppBarThemeData(
      // backgroundColor: _lightColorSchem.onPrimaryContainer,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(fontSize: 32, color: _lightColorSchem.onPrimary),
    ),
  );
  static final darkTheme = ThemeData(
    colorScheme: _darkColorSchem,
    appBarTheme: AppBarThemeData(
      // backgroundColor: _darkColorSchem.primary
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(fontSize: 32, color: _darkColorSchem.onPrimary),
    ),
  );
}

// extension ThemeGetter on BuildContext {
//   ColorScheme get colorScheme => Theme.of(this).colorScheme;
// }
