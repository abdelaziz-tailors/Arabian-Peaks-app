import 'dart:convert';

import 'package:arabian_peaks_app/app/main.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../helpers/utils/firebase_options.dart';

class MyNotification {
  static Future<void> initialize(FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
    // Android & iOS Initialization
    const AndroidInitializationSettings androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
    final InitializationSettings initSettings = InitializationSettings(android: androidInit, iOS: iosInit);

    // Start initialization
    flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        if (response.payload != null && response.payload!.isNotEmpty) {
          try {
            final data = jsonDecode(response.payload!);
            if (kDebugMode) print("🔄 Notification clicked with payload: $data");
            // Navigate to specific screen or handle data here
          } catch (e) {
            if (kDebugMode) print("❌ Payload decode error: $e");
          }
        }
      },
    );

    // iOS permission request
    await FirebaseMessaging.instance.requestPermission(alert: true, badge: true, sound: true);

    // Get FCM Token
    final String? token;

    try {
      token = await FirebaseMessaging.instance.getToken();
      if (kDebugMode) print('✅ FCM Token: $token');
    } catch (e) {
      if (kDebugMode) print('❌ Failed to get token: $e');
    }

    // TODO: Send the token to your backend/server here if needed

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (kDebugMode) print('📩 Foreground Message: ${message.data}');
      MyNotification.showNotification(message, flutterLocalNotificationsPlugin, false);
    });

    // Handle notification tap (app in background)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (kDebugMode) print('📲 App opened via notification');
      // TODO: Navigate based on message.data if needed
    });

    // Background message handler
    FirebaseMessaging.onBackgroundMessage(myBackgroundMessageHandler);
  }

  static Future<void> showNotification(RemoteMessage message, FlutterLocalNotificationsPlugin fln, bool isDataOnly) async {
    final String? title = message.data['title'] ?? message.notification?.title;
    final String? body = message.data['body'] ?? message.notification?.body;

    await showBigTextNotification(title ?? 'Notification', body ?? '', message.data, fln);
  }

  static Future<void> showBigTextNotification(String? title, String body, Map<String, dynamic> data, FlutterLocalNotificationsPlugin fln) async {
    final BigTextStyleInformation bigTextStyleInformation = BigTextStyleInformation(body, htmlFormatBigText: true, contentTitle: title, htmlFormatContentTitle: true);

    final AndroidNotificationDetails androidDetails = AndroidNotificationDetails('high_importance_channel', 'High Importance Notifications', importance: Importance.max, priority: Priority.high, playSound: true, styleInformation: bigTextStyleInformation);

    final NotificationDetails platformDetails = NotificationDetails(android: androidDetails);

    await fln.show(0, title, body, platformDetails, payload: jsonEncode(data));
  }
}

// Call this method globally to show a custom local notification
Future<void> showCustomNotification() async {
  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails('custom_channel', 'Custom Channel', importance: Importance.max, priority: Priority.high, playSound: true);

  const NotificationDetails notificationDetails = NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.show(0, '🔔 Custom Notification', 'This is a custom notification message.', notificationDetails);
}

// Background handler must be a top-level function
Future<void> myBackgroundMessageHandler(RemoteMessage message) async {
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }
  await MyNotification.showNotification(message, flutterLocalNotificationsPlugin, false);
}
