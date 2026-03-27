import 'dart:convert';
import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/permissions/notification_permission_handler.dart';

// This must be a top-level function
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you need to do any initialization here (e.g., Firebase.initializeApp())
  debugPrint('Handling a background message: ${message.messageId}');
}

class NotificationHelper {
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This channel is used for important notifications.',
    importance: Importance.high,
  );

  static Future<void> init() async {
    // Register background handler first
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Permission request removed from init to support custom dialog with BuildContext
    // Use NotificationHelper.requestPermission(context) on Onboarding/HomeScreen

    // Set foreground notification presentation options
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true, 
          badge: true, 
          sound: true, 
        );

    // Initialize local notifications
    await _initLocalNotifications();

    // Initialize FCM handlers
    await _initFCM();
  }

  static Future<void> _initLocalNotifications() async {
    // NOTE: Make sure inside android/app/src/main/res/drawable you have 'notification_icon' or update it below
    const androidSettings = AndroidInitializationSettings('logo_red');
    const iosSettings = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap when app is in foreground/background via LocalNotifications
        final payload = details.payload;
        if (payload != null) {
          final data = json.decode(payload);
          handleNotificationTap(data);
        }
      },
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);
  }

  static Future<void> _initFCM() async {
    // Get FCM token
    String? token = await _firebaseMessaging.getToken();
    debugPrint('FCM Token: $token');

    // Handle token refresh
    _firebaseMessaging.onTokenRefresh.listen((token) async {
      debugPrint('FCM Token Refreshed: $token');
      final context = appNavigatorKey.currentContext;
      if (context != null) {
        // Automatically syncs to general cubit
        context.read<GeneralCubit>().initFcm();
      }
    });

    // Handle FCM messages when app is in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.notification != null) {
        log("Foreground message: ${message.data}");
        
        // Custom foreground reload triggers if needed
        _triggerForegroundUpdate(message.data);

        _showNotification(
          title: message.notification?.title ?? 'New Notification',
          body: message.notification?.body ?? '',
          payload: json.encode(message.data),
        );
      }
    });

    // Handle FCM messages when app is launched from critical background notifications
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      handleNotificationTap(message.data);
    });
    
    // Check if app was opened via notification explicitly from terminated state
    _firebaseMessaging.getInitialMessage().then((message) {
      if (message != null) {
        handleNotificationTap(message.data);
      }
    });
  }

  static Future<void> _showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.high,
      priority: Priority.high,
      icon: 'logo_red', // fallback to launcher icon
    );

    final iosDetails = const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final notificationId = DateTime.now().millisecondsSinceEpoch.remainder(100000);

    await _localNotifications.show(
      id: notificationId,
      title: title,
      body: body,
      notificationDetails: details,
      payload: payload,
    );
  }

  /// Handles global notification taps resulting in Navigation
  static void handleNotificationTap(Map<String, dynamic> data) async {
    debugPrint('Notification tapped with data: $data');
    final context = appNavigatorKey.currentContext;
    if (context == null) return;

    // Standard Direct Redirect Example: {"route": "/payments"}
    if (data['route'] != null) {
      final route = data['route'].toString();
      Navigator.of(context).pushNamed(route);
      return;
    }

    // Task Redirect Example: {"action": "task_assigned", "taskId": "42"}
    if (data['action'] == 'task_assigned' && data['taskId'] != null) {
      // You can do parameter parses here:
       Navigator.of(context).pushNamed(AppRoutes.orderDetails, arguments: data['taskId']);
    }
  }

  /// Optional hooks to synchronize UI in Foreground when certain actions are broadcasted via Push
  static void _triggerForegroundUpdate(Map<String, dynamic> data) {
    debugPrint('Foreground notification trigger: $data');
    final context = appNavigatorKey.currentContext;
    if (context == null) return;

    // Standard hook triggers you want to force re-fetches on (eg. notification dot, updates count)
    // context.read<NotificationsCubit>().getNotificationsCount();
  }

  /// Request permission using the custom dialog handler
  static Future<bool> requestPermission(BuildContext context) async {
    return await NotificationPermissionHandler().requestPermission(context);
  }

  // Public method to show local notification
  static Future<void> showLocalNotification({
    required String title,
    required String body,
    Map<String, dynamic>? payload,
  }) async {
    await _showNotification(
      title: title,
      body: body,
      payload: payload != null ? json.encode(payload) : null,
    );
  }

  static Future<String?> getFCMToken() async {
    return await _firebaseMessaging.getToken();
  }

  static Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  static Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }
}
