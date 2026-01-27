import 'package:flutter/material.dart';

extension ScreenExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  bool get isSmallScreen => screenWidth < 640;
  bool get isMediumScreen => screenWidth >= 640 && screenWidth < 1024;
  bool get isLargeScreen => screenWidth >= 1024;

  bool get isDarkMode => MediaQuery.of(this).platformBrightness == Brightness.dark;

  bool get isPortrait => MediaQuery.of(this).orientation == Orientation.portrait;
  bool get isLandscape => MediaQuery.of(this).orientation == Orientation.landscape;
}