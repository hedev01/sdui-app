import 'package:flutter/material.dart';

class Helper {
  static Color parseColor(String? hex) {
    if (hex == null || hex.isEmpty) {
      return Colors.white;
    }

    hex = hex.replaceFirst('#', '');

    if (hex.length == 6) {
      hex = 'FF$hex';
    }

    return Color(int.parse(hex, radix: 16));
  }

  static TextAlign? textAlign(String align) {
    switch (align) {
      case "center":
        return TextAlign.center;

      case "right":
        return TextAlign.right;

      case "left":
        return TextAlign.left;

      default:
        return TextAlign.center;
    }
  }
}
