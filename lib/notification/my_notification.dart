import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../main.dart';

class MyNotification {
  static Future<void> initialize(FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    var androidInitialize = const AndroidInitializationSettings('@mipmap/ic_launcher');
    var iOSInitialize = const DarwinInitializationSettings();
    var initializationSettings = InitializationSettings(android: androidInitialize, iOS: iOSInitialize);
    flutterLocalNotificationsPlugin.initialize(initializationSettings, onDidReceiveNotificationResponse: (NotificationResponse data) async {
      if (data.payload != null && data.payload!.isNotEmpty) {
        try {
        } catch (e) {
          if (kDebugMode) print(e);
        }
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      MyNotification.showNotification(message, flutterLocalNotificationsPlugin, false);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    });

    FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);

  }

  static Future<void> showNotification(RemoteMessage message, FlutterLocalNotificationsPlugin fln, bool data) async {
    String? title = message.data['title'] ?? message.notification?.title;
    String? body = message.data['body'] ?? message.notification?.body;
    String? image = message.data['image']?.isNotEmpty == true ? message.data['image'] : null;

    if (image != null && image.startsWith('http')) {
      try {
        await showBigTextNotification(title, body??'', message.data, fln);
      } catch (e) {
        await showBigTextNotification(title ?? 'Notification', body ?? '', message.data, fln);
      }
    } else {
      await showBigTextNotification(title ?? 'Notification', body ?? '', message.data, fln);
    }
  }


  static Future<void> showBigTextNotification(
      String? title, String body, Map<String, dynamic> data, FlutterLocalNotificationsPlugin fln) async {

    BigTextStyleInformation bigTextStyleInformation = BigTextStyleInformation(
      body,
      htmlFormatBigText: true,
      contentTitle: title,
      htmlFormatContentTitle: true,
    );

    AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
      'high_importance_channel',
      'Notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('alert'), // تأكد أن اسم الملف بدون الامتداد
    );

    NotificationDetails platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics);

    await fln.show(0, title, body, platformChannelSpecifics, payload: jsonEncode(data));
  }
}


Future<void> saveUserNotificationSound(String soundFileName) async {
  await prefs?.setString('notification_sound', soundFileName);
}

Future<String?> getUserNotificationSound() async {
  return prefs?.getString('notification_sound') ?? 'default_sound'; // قيمة افتراضية
}

Future<void> showCustomNotification() async {
  String? soundFile = await getUserNotificationSound();

  AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'channel_id',
    'القناة الرئيسية',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    sound: RawResourceAndroidNotificationSound('alert'), // استخدم الصوت المختار
  );

  NotificationDetails notificationDetails =
  NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.show(
    0,
    'عنوان الإشعار',
    'هذا إشعار بصوت مخصص',
    notificationDetails,
  );
}


Future<void> myBackgroundMessageHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  MyNotification.showNotification(message, flutterLocalNotificationsPlugin, false);
}
