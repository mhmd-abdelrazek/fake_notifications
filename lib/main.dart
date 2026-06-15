import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'dart:math';

import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: FakeNotificationsScreen());
  }
}

class FakeNotificationsScreen extends StatelessWidget {
  const FakeNotificationsScreen({super.key});

  int _id() => Random().nextInt(999999);

  Future<void> _send(String title, String body) async {
    await NotificationService.show(id: _id(), title: title, body: body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fake Notifications')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () => _send('WhatsApp', 'Ahmed: Where are you?'),
              child: const Text('WhatsApp Notification'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () =>
                  _send('Facebook', 'Mohamed commented on your post.'),
              child: const Text('Facebook Notification'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () => _send('Instagram', 'Sara liked your photo.'),
              child: const Text('Instagram Notification'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () => _send('Bank', 'Payment of EGP 250 received.'),
              child: const Text('Bank Notification'),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () =>
                  _send('Random Notification', DateTime.now().toString()),
              child: const Text('Random Notification'),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin instance =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: android);

    await instance.initialize(settings: settings);
  }

  static Future<void> show({
    required String title,
    required String body,
    int id = 0,
  }) async {
    const android = AndroidNotificationDetails(
      'fake_notifications',
      'Fake Notifications',
      channelDescription: 'Testing notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    await instance.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(android: android),
    );
  }
}
