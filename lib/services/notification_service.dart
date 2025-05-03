import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    final ios = DarwinInitializationSettings();
    await _plugin.initialize(InitializationSettings(android: android, iOS: ios));
  }

  static Future<void> show(int id, String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      'news', 'News',
      importance: Importance.max, priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();
    await _plugin.show(id, title, body, NotificationDetails(android: androidDetails, iOS: iosDetails));
  }
}
