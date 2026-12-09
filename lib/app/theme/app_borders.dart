import 'package:flutter/material.dart';

abstract class AppBorders {
  static const double _radius = 36;
  static OutlineInputBorder input(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
