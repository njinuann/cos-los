import 'package:flutter/material.dart';
import 'package:another_flushbar/flushbar.dart';

class FlushbarWidget {
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    required Color titleColor,
    required Color backgroundColour,
    Duration duration = const Duration(seconds: 4),
  }) {
    Flushbar(
      flushbarPosition: FlushbarPosition.TOP,
      flushbarStyle: FlushbarStyle.FLOATING,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(8),
      title: title,
      titleColor: titleColor,
      backgroundColor: backgroundColour,
      message: message,
      duration: duration,
      forwardAnimationCurve: Curves.easeInOut,
      reverseAnimationCurve: Curves.easeOut,
    ).show(context);
  }
}