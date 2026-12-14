import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:domain/domain.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared/shared.dart';
import 'package:uzbekistan_travel/di/injection.dart';

class NotificationService {
  NotificationService._privateConstructor();

  static final NotificationService _instance =
      NotificationService._privateConstructor();

  factory NotificationService() => _instance;

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel',
    'MyUzbekistan',
    importance: Importance.high,
  );
  final topics = [
    "myuzb_topic_1",
    "myuzb_topic_2",
    "myuzb_topic_3",
    "myuzb_topic_4",
    "myuzb_topic_5",
    "myuzb_topic_6",
    "myuzb_topic_7",
    "myuzb_topic_8",
    "myuzb_topic_9",
    "myuzb_topic_10",
  ];

  Future<NotificationSettings> requestPermission() async {
    return await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<String?> getToken() async {
    return FirebaseMessaging.instance.getToken();
  }

  void logRemoteMessage(RemoteMessage message) {
    debugPrint("🔔 RemoteMessage:");
    debugPrint("From: ${message.from}");
    debugPrint("CollapseKey: ${message.collapseKey}");
    debugPrint("MessageId: ${message.messageId}");
    debugPrint("MessageType: ${message.messageType}");
    debugPrint("SentTime: ${message.sentTime}");
    debugPrint("ThreadId: ${message.threadId}");
    debugPrint("TTL: ${message.ttl}");

    if (message.notification != null) {
      final n = message.notification!;
      debugPrint("Notification:");
      debugPrint("  Title: ${n.title}");
      debugPrint("  Body: ${n.body}");
      debugPrint("  Android Channel: ${n.android?.channelId}");
      debugPrint("  Apple Subtitle: ${n.apple?.subtitle}");
    }
    if (message.data.isNotEmpty) {
      debugPrint("Data:");
      message.data.forEach((key, value) {
        debugPrint("  $key: $value");
      });
    }
  }

  Future<void> listenNotification({
    required void Function(RemoteMessage) onOpened,
  }) async {
    void open(RemoteMessage message) {
      logRemoteMessage(message);
      onOpened(message);
    }

    FirebaseMessaging.onMessageOpenedApp.listen(open);
    FirebaseMessaging.onMessage.listen((message) {
      logRemoteMessage(message);
      _showForeground(message);
    });
    await _prepareForegroundDisplay(open);
    final initial = await _messaging.getInitialMessage();
    if (initial != null) open(initial);
  }

  Future<void> _prepareForegroundDisplay(
    void Function(RemoteMessage) open,
  ) async {
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    if (!Platform.isAndroid) return;
    await _localNotifications.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (response) {
        final message = _messageOf(response.payload);
        if (message != null) open(message);
      },
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_androidChannel);

    final launch = await _localNotifications.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      final message = _messageOf(launch?.notificationResponse?.payload);
      if (message != null) open(message);
    }
  }

  RemoteMessage? _messageOf(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    final decoded = jsonDecode(payload);
    if (decoded is! Map) return null;
    return RemoteMessage(data: Map<String, dynamic>.from(decoded));
  }

  void _showForeground(RemoteMessage message) {
    final notification = message.notification;
    if (!Platform.isAndroid || notification == null) return;
    _localNotifications.show(
      id: message.messageId.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _androidChannel.id,
          _androidChannel.name,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      payload: jsonEncode(message.data),
    );
  }

  Future<void> init() async {
    final settings = await requestPermission();
    if (!kDebugMode) return;
    debugPrint("Notification permission: ${settings.authorizationStatus.name}");
    try {
      debugPrint("FCM token: ${await _messaging.getToken()}");
    } catch (e) {
      debugPrint("FCM token unavailable: $e");
    }
  }

  Future<void> subscribeToTopic() async {
    final oldTopic = getIt<SecurityStorage>().getTopic();
    final currentTopic = oldTopic ?? topics[Random().nextInt(topics.length)];
    debugPrint("currentTopic $currentTopic");
    await _messaging.subscribeToTopic(currentTopic);
    await getIt<SecurityStorage>().setTopic(currentTopic);
  }

  Future<void> unsubscribeFromTopic() async {
    final topic = getIt<SecurityStorage>().getTopic();
    if (topic == null) return;
    debugPrint("unsubscribing from topic $topic");
    await _messaging.unsubscribeFromTopic(topic);
  }
}
