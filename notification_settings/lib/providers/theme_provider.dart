import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeData = ThemeMode.light;

  ThemeMode get themeData => _themeData;

  void changeTheme() {
    _themeData =
        _themeData == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
