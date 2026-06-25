import 'package:flutter_local_notifications/flutter_local_notifications.dart';


class NoticationHelper{
  static FlutterLocalNotificationsPlugin notification = FlutterLocalNotificationsPlugin();


  static initiatize()async {
  AndroidInitializationSettings android = AndroidInitializationSettings('@mipmap/ic_launcher');
  InitializationSettings initializationSettings = InitializationSettings(android: android);

  await notification.initialize(settings: initializationSettings);

}
static Future<void> show()async{
  AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'channel_id',
    'General Notifications',
    importance: Importance.max,
    priority: Priority.high);

  NotificationDetails details =
  NotificationDetails(android: androidDetails);

  await notification.show(
    id: 100,
    title: 'Hello',
    body: 'This is a test notification',

    notificationDetails: details,
  );



}

}

