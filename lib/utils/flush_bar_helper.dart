import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

class FlushBarHelper {
  static void flushBarErrorMessage(String message, BuildContext context) {
    Flushbar(
      message: message,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(8),
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 3),
    ).show(context); // <- only this
  }

  static void flushBarSuccessMessage(String message, BuildContext context) {
    Flushbar(
      message: message,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(8),
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 3),
    ).show(context);
  }
}
