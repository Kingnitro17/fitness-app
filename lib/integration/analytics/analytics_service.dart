import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Analytics Service Provider
final analyticsServiceProvider = Provider<AnalyticsService>((ref) => AnalyticsService());

/// Analytics Service - Firebase/Amplitude stub with comprehensive tracking
class AnalyticsService {
  final List<Map<String, dynamic>> _eventQueue = [];
  Timer? _flushTimer;
  bool _initialized = false;

  /// Initialize analytics
  Future<void> initialize() async {
    if (_initialized) return;
    
    try {
      // Initialize Firebase Analytics
      // await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
      
      // Initialize Amplitude (stub)
      // Amplitude.getInstance().init('AMPLITUDE_API_KEY');
      
      // Set up periodic flush
      _flushTimer = Timer.periodic(const Duration(seconds: 30), (_) => _flushEvents());
      
      _initialized = true;
      debugPrint('Analytics initialized');
    } catch (e) {
      debugPrint('Analytics initialization error: $e');
    }
  }

  /// Track event with properties
  void trackEvent(String eventName, {Map<String, dynamic>? properties}) {
    if (!_initialized) {
      debugPrint('Analytics not initialized. Event queued: $eventName');
    }
    
    final event = {
      'name': eventName,
      'properties': properties ?? {},
      'timestamp': DateTime.now().toIso8601String(),
      'session_id': _getSessionId(),
    };
    
    _eventQueue.add(event);
    
    // Flush immediately for critical events
    if (_isCriticalEvent(eventName)) {
      _flushEvents();
    }
    
    debugPrint('Event tracked: $eventName');
  }

  /// Track screen view
  void trackScreenView(String screenName, {String? screenClass}) {
    trackEvent('screen_view', properties: {
      'screen_name': screenName,
      'screen_class': screenClass,
    });
  }

  /// Track user action
  void trackUserAction(String action, {String? category, String? label, dynamic value}) {
    trackEvent('user_action', properties: {
      'action': action,
      'category': category,
      'label': label,
      'value': value,
    });
  }

  /// Track workout completed
  void trackWorkoutCompleted({
    required String workoutId,
    required String workoutType,
    required int durationMinutes,
    required int caloriesBurned,
    required double intensity,
  }) {
    trackEvent('workout_completed', properties: {
      'workout_id': workoutId,
      'workout_type': workoutType,
      'duration_minutes': durationMinutes,
      'calories_burned': caloriesBurned,
      'intensity': intensity,
    });
  }

  /// Track class booking
  void trackClassBooking({
    required String classId,
    required String className,
    required String instructor,
    required bool isWaitlist,
  }) {
    trackEvent('class_booked', properties: {
      'class_id': classId,
      'class_name': className,
      'instructor': instructor,
      'is_waitlist': isWaitlist,
    });
  }

  /// Track membership upgrade
  void trackMembershipUpgrade({
    required String fromTier,
    required String toTier,
    required double amount,
    required String currency,
  }) {
    trackEvent('membership_upgraded', properties: {
      'from_tier': fromTier,
      'to_tier': toTier,
      'revenue': amount,
      'currency': currency,
    });
  }

  /// Track bot interaction
  void trackBotInteraction({
    required String messageType,
    required String botMode,
    required int responseTimeMs,
  }) {
    trackEvent('bot_interaction', properties: {
      'message_type': messageType,
      'bot_mode': botMode,
      'response_time_ms': responseTimeMs,
    });
  }

  /// Track achievement unlocked
  void trackAchievementUnlocked({
    required String achievementId,
    required String achievementName,
  }) {
    trackEvent('achievement_unlocked', properties: {
      'achievement_id': achievementId,
      'achievement_name': achievementName,
    });
  }

  /// Track progress milestone
  void trackProgressMilestone({
    required String milestoneType,
    required double value,
    required String unit,
  }) {
    trackEvent('progress_milestone', properties: {
      'milestone_type': milestoneType,
      'value': value,
      'unit': unit,
    });
  }

  /// Track video engagement
  void trackVideoEngagement({
    required String videoId,
    required String videoTitle,
    required int watchDurationSeconds,
    required int totalDurationSeconds,
    required bool completed,
  }) {
    trackEvent('video_engagement', properties: {
      'video_id': videoId,
      'video_title': videoTitle,
      'watch_duration_seconds': watchDurationSeconds,
      'total_duration_seconds': totalDurationSeconds,
      'completion_rate': watchDurationSeconds / totalDurationSeconds,
      'completed': completed,
    });
  }

  /// Set user properties
  Future<void> setUserProperties({
    required String userId,
    String? membershipTier,
    String? fitnessGoal,
    int? age,
    String? gender,
    double? height,
    double? weight,
  }) async {
    if (!_initialized) return;
    
    final properties = {
      'user_id': userId,
      if (membershipTier != null) 'membership_tier': membershipTier,
      if (fitnessGoal != null) 'fitness_goal': fitnessGoal,
      if (age != null) 'age': age,
      if (gender != null) 'gender': gender,
      if (height != null) 'height': height,
      if (weight != null) 'weight': weight,
    };
    
    // Firebase Analytics
    // await FirebaseAnalytics.instance.setUserId(id: userId);
    // await FirebaseAnalytics.instance.setUserProperties(properties: properties);
    
    // Amplitude
    // Amplitude.getInstance().setUserId(userId);
    // Amplitude.getInstance().setUserProperties(properties);
    
    debugPrint('User properties set: $properties');
  }

  /// Track app open
  void trackAppOpen() {
    trackEvent('app_open');
  }

  /// Track app close
  void trackAppClose() {
    trackEvent('app_close');
    _flushEvents();
  }

  /// Flush events to analytics platforms
  Future<void> _flushEvents() async {
    if (_eventQueue.isEmpty) return;
    
    final events = List<Map<String, dynamic>>.from(_eventQueue);
    _eventQueue.clear();
    
    try {
      // Send to Firebase Analytics
      for (final event in events) {
        // await FirebaseAnalytics.instance.logEvent(
        //   name: event['name'],
        //   parameters: event['properties'],
        // );
      }
      
      // Send to Amplitude
      // for (final event in events) {
      //   Amplitude.getInstance().logEvent(
      //     event['name'],
      //     eventProperties: event['properties'],
      //   );
      // }
      
      debugPrint('Flushed ${events.length} events');
    } catch (e) {
      debugPrint('Error flushing events: $e');
      // Re-queue failed events
      _eventQueue.addAll(events);
    }
  }

  /// Check if event is critical and should be flushed immediately
  bool _isCriticalEvent(String eventName) {
    final criticalEvents = [
      'membership_upgraded',
      'purchase_completed',
      'user_signup',
      'class_booked',
    ];
    return criticalEvents.contains(eventName);
  }

  /// Generate session ID
  String _getSessionId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Dispose
  void dispose() {
    _flushTimer?.cancel();
    _flushEvents();
  }
}

/// Analytics Event Names
class AnalyticsEvents {
  static const String appOpen = 'app_open';
  static const String appClose = 'app_close';
  static const String screenView = 'screen_view';
  static const String userSignup = 'user_signup';
  static const String userLogin = 'user_login';
  static const String userLogout = 'user_logout';
  static const String workoutStarted = 'workout_started';
  static const String workoutCompleted = 'workout_completed';
  static const String workoutCancelled = 'workout_cancelled';
  static const String classBooked = 'class_booked';
  static const String classCancelled = 'class_cancelled';
  static const String membershipViewed = 'membership_viewed';
  static const String membershipUpgraded = 'membership_upgraded';
  static const String botMessageSent = 'bot_message_sent';
  static const String botResponseReceived = 'bot_response_received';
  static const String videoPlayed = 'video_played';
  static const String videoCompleted = 'video_completed';
  static const String achievementUnlocked = 'achievement_unlocked';
  static const String progressLogged = 'progress_logged';
  static const String settingsChanged = 'settings_changed';
  static const String errorOccurred = 'error_occurred';
}

/// Analytics Mixin for easy integration
mixin AnalyticsMixin on ConsumerWidget {
  AnalyticsService getAnalytics(WidgetRef ref) {
    return ref.read(analyticsServiceProvider);
  }

  void trackScreen(WidgetRef ref, String screenName) {
    ref.read(analyticsServiceProvider).trackScreenView(screenName);
  }

  void trackEvent(WidgetRef ref, String eventName, {Map<String, dynamic>? properties}) {
    ref.read(analyticsServiceProvider).trackEvent(eventName, properties: properties);
  }
}
