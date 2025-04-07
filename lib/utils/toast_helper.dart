import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

class ToastHelper {
  static void showSuccess(String message) {
    _showToast(
      message,
      backgroundColor: Colors.green,
      icon: Icons.check_circle,
    );
  }

  static void showError(String message) {
    _showToast(
      message,
      backgroundColor: Colors.red,
      icon: Icons.error,
    );
  }

  static void showWarning(String message) {
    _showToast(
      message,
      backgroundColor: Colors.orange,
      icon: Icons.warning,
    );
  }

  static void showInfo(String message) {
    _showToast(
      message,
      backgroundColor: Colors.blue,
      icon: Icons.info,
    );
  }

  static void _showToast(
      String message, {
        required Color backgroundColor,
        required IconData icon,
        ToastGravity gravity = ToastGravity.BOTTOM,
        double fontSize = 16.0,
        Toast toastLength = Toast.LENGTH_SHORT,
      }) {
    Fluttertoast.showToast(
      msg: "  $message", // إضافة مسافة بين الأيقونة والنص
      gravity: gravity,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: fontSize,
      toastLength: toastLength,
    );
  }
}
