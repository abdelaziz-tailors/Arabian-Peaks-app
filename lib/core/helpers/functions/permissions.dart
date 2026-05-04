import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class Permissions {
  static Future<bool> toggleNotificationsPermission(
    BuildContext context,
  ) async {
    PermissionStatus status = await Permission.notification.status;
    if (status.isGranted) {
      final bool opened = await openAppSettings();
      if (opened) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("يرجى إيقاف الإشعارات من الإعدادات")),
          );
        }
      }
      return false;
    }

    if (status.isPermanentlyDenied) {
      bool opened = await openAppSettings();
      if (opened && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("يرجى تفعيل الإشعارات من الإعدادات")),
        );
      }
      return false;
    }

    if (status.isDenied) {
      PermissionStatus newStatus = await Permission.notification.request();

      if (newStatus.isGranted) {
        return true;
      } else if (newStatus.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }
    }
    return false;
  }

  static Future<bool> isNotificationGranted() async {
    return await Permission.notification.isGranted;
  }
}
