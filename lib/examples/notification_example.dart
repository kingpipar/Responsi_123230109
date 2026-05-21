// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class ExampleNotificationService {
//   static final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const ios = DarwinInitializationSettings();
//     const settings = InitializationSettings(android: android, iOS: ios);
//     await _plugin.initialize(settings);
//   }

//   static Future<void> show(String title, String body) async {
//     const androidDetails = AndroidNotificationDetails(
//       'example_channel',
//       'Example',
//       channelDescription: 'Example notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//     const details = NotificationDetails(android: androidDetails, iOS: DarwinNotificationDetails());
//     await _plugin.show(0, title, body, details);
//   }
// }

// // Usage example (call from your widget or controller after init):
// // await ExampleNotificationService.init();
// // ExampleNotificationService.show('Test', 'This is a notification');
// // Note: Ensure to handle permissions for iOS and test on a real device for notifications.
// // ini kaya di services/notification_service.dart, tapi ini contoh penggunaannya di lib/examples/notification_example.dart
