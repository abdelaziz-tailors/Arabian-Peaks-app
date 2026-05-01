import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

/// أنواع التوست المتاحة
enum ToastType { success, error, info, warning }

class FlutterToast {
  static void showToast(String message, {ToastType type = ToastType.info}) {
    Color backgroundColor;
    switch (type) {
      case ToastType.success:
        backgroundColor = Colors.green;
        break;
      case ToastType.error:
        backgroundColor = Colors.red;
        break;
      case ToastType.info:
        backgroundColor = Colors.blue;
        break;
      case ToastType.warning:
        backgroundColor = Colors.orange;
        break;
    }

    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}
