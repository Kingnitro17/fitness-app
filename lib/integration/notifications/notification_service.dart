import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Notification Service Provider
final notificationServiceProvider = Provider<NotificationService>((ref) => NotificationService());

/// Notification Service - Handles FCM, local notifications, and web push
class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  
  bool _initialized = false;
  StreamController<RemoteMessage>? _messageController;

  /// Initialize notifications
  Future<void> initialize() async {
    if (_initialized) return;
    
    try {
      // Request permissions (iOS)
      if (!kIsWeb && (Platform.isIOS || Platform.isMacOS)) {
        await _fcm.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          provisional: false,
        );
      }
      
      // Initialize local notifications
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings();
      
      await _localNotifications.initialize(
        const InitializationSettings(
          android: androidSettings,
          iOS: iosSettings,
        ),
        onDidReceiveNotificationResponse: _onNotificationTap,
      );
      
      // Handle FCM messages
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
      FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
      
      // Get FCM token
      final token = await _fcm.getToken();
      debugPrint('FCM Token: $token');
      
      // Subscribe to topics
      await _fcm.subscribeToTopic('all_users');
      await _fcm.subscribeToTopic('workout_reminders');
      
      _initialized = true;
    } catch (e) {
      debugPrint('Notification initialization error: $e');
    }
  }

  /// Handle foreground messages
  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Foreground message: ${message.notification?.title}');
    
    _showLocalNotification(
      title: message.notification?.title ?? 'Future Times Fitness',
      body: message.notification?.body ?? '',
      payload: message.data.toString(),
    );
    
    _messageController?.add(message);
  }

  /// Handle background messages
  void _handleBackgroundMessage(RemoteMessage message) {
    debugPrint('Background message: ${message.notification?.title}');
  }

  /// Show local notification
  Future<void> _showLocalNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    if (kIsWeb) return; // Skip on web
    
    const androidDetails = AndroidNotificationDetails(
      'future_times_channel',
      'Future Times Fitness',
      channelDescription: 'Workout reminders and fitness updates',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      enableVibration: true,
      playSound: true,
    );
    
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    
    await _localNotifications.show(
      DateTime.now().millisecond,
      title,
      body,
      const NotificationDetails(android: androidDetails, iOS: iosDetails),
      payload: payload,
    );
  }

  /// Schedule workout reminder
  Future<void> scheduleWorkoutReminder({
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    if (kIsWeb) {
      // Web: Use a timer-based approach
      final delay = scheduledDate.difference(DateTime.now());
      if (delay.isNegative) return;
      
      Timer(delay, () {
        _showInAppNotification(title: title, body: body);
      });
      return;
    }
    
    // Mobile: Use local notifications scheduling
    final androidDetails = AndroidNotificationDetails(
      'workout_reminders',
      'Workout Reminders',
      channelDescription: 'Scheduled workout reminders',
      importance: Importance.high,
    );
    
    final iosDetails = const DarwinNotificationDetails();
    
    await _localNotifications.zonedSchedule(
      scheduledDate.millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      scheduledDate,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  /// Show in-app notification (for web)
  void _showInAppNotification({required String title, required String body}) {
    // This would be implemented with a custom overlay in the UI
    debugPrint('In-app notification: $title - $body');
  }

  /// Handle notification tap
  void _onNotificationTap(NotificationResponse response) {
    debugPrint('Notification tapped: ${response.payload}');
    // Navigate based on payload
  }

  /// Cancel all notifications
  Future<void> cancelAll() async {
    await _localNotifications.cancelAll();
  }

  /// Get message stream
  Stream<RemoteMessage> get messageStream {
    _messageController ??= StreamController<RemoteMessage>.broadcast();
    return _messageController!.stream;
  }

  /// Dispose
  void dispose() {
    _messageController?.close();
  }
}

/// Background message handler (must be top-level)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background handler: ${message.notification?.title}');
}

/// Notification Types
enum NotificationType {
  workoutReminder,
  classBooking,
  achievement,
  membershipExpiry,
  promotion,
  system,
}

extension NotificationTypeExtension on NotificationType {
  String get title {
    switch (this) {
      case NotificationType.workoutReminder:
        return 'Workout Time!';
      case NotificationType.classBooking:
        return 'Class Reminder';
      case NotificationType.achievement:
        return 'Achievement Unlocked!';
      case NotificationType.membershipExpiry:
        return 'Membership Status';
      case NotificationType.promotion:
        return 'Special Offer';
      case NotificationType.system:
        return 'Future Times Fitness';
    }
  }
}

/// Notification Templates
class NotificationTemplates {
  static Map<String, String> workoutReminder(String workoutName) => {
    'title': 'Time to crush $workoutName! 💪',
    'body': 'Your scheduled workout is ready. Let\'s get moving!',
  };

  static Map<String, String> classReminder(String className, String time) => {
    'title': 'Upcoming Class: $className',
    'body': 'Starts in 30 minutes at $time. Don\'t be late!',
  };

  static Map<String, String> achievementUnlocked(String achievementName) => {
    'title': '🏆 Achievement Unlocked!',
    'body': 'Congratulations! You\'ve earned "$achievementName"',
  };

  static Map<String, String> membershipExpiring(int daysLeft) => {
    'title': 'Membership Expiring Soon',
    'body': 'Only $daysLeft days left. Renew now to keep your progress!',
  };

  static Map<String, String> streakReminder(int currentStreak) => {
    'title': '🔥 Keep the Streak Alive!',
    'body': 'You\'re on a $currentStreak day streak. Workout today to keep it going!',
  };
}
