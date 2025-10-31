import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications = 
      FlutterLocalNotificationsPlugin();

  static bool _initialized = false;

  // Initialize the notification service
  Future<void> initialize() async {
    if (_initialized) return;

    const AndroidInitializationSettings androidSettings = 
        AndroidInitializationSettings('@mipmap/ic_launcher');
    
    const DarwinInitializationSettings iosSettings = 
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    _initialized = true;
  }

  // Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap - you can navigate to specific screens here
    debugPrint('Notification tapped: ${response.payload}');
  }

  // Show immediate notification
  Future<void> showNotification(String title, String body, {String? payload}) async {
    if (!_initialized) await initialize();

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'cookease_channel',
      'CookEase Notifications',
      channelDescription: 'Notifications for CookEase recipe app',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFFF8C94), // Primary color
      playSound: true,
      enableVibration: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      details,
      payload: payload,
    );
  }

  // Schedule daily reminder notification
  Future<void> scheduleDailyReminder() async {
    if (!_initialized) await initialize();

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'daily_reminder',
      'Daily Recipe Reminder',
      channelDescription: 'Daily reminders to try new recipes',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFF88D8B0), // Secondary color
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Schedule for 8:00 AM daily
    await _notifications.zonedSchedule(
      0,
      'Good Morning! 🌅',
      'Ready to cook something delicious today? Check out our new recipes!',
      _nextInstanceOfTime(8, 0),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  // Schedule weekly recipe suggestion
  Future<void> scheduleWeeklySuggestion() async {
    if (!_initialized) await initialize();

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'weekly_suggestion',
      'Weekly Recipe Suggestions',
      channelDescription: 'Weekly recipe recommendations',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFF8E9A1), // Accent color
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Schedule for Sunday at 6:00 PM
    await _notifications.zonedSchedule(
      1,
      'Weekly Recipe Roundup! 📚',
      'Discover this week\'s trending recipes and cooking tips!',
      _nextInstanceOfTime(18, 0, DateTime.sunday),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  // Schedule cooking reminder
  Future<void> scheduleCookingReminder({
    required String recipeName,
    required int minutes,
  }) async {
    if (!_initialized) await initialize();

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'cooking_reminder',
      'Cooking Reminder',
      channelDescription: 'Reminders while cooking',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFFF8C94),
      playSound: true,
      enableVibration: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final scheduledTime = tz.TZDateTime.now(tz.getLocation('UTC')).add(Duration(minutes: minutes));

    await _notifications.zonedSchedule(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      'Cooking Reminder ⏰',
      'Time to check on your $recipeName!',
      scheduledTime,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  // Schedule meal prep reminder
  Future<void> scheduleMealPrepReminder() async {
    if (!_initialized) await initialize();

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'meal_prep',
      'Meal Prep Reminder',
      channelDescription: 'Weekly meal prep reminders',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFF88D8B0),
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Schedule for Saturday at 10:00 AM
    await _notifications.zonedSchedule(
      2,
      'Meal Prep Time! 🥗',
      'Plan your meals for the week ahead. Check out our meal prep recipes!',
      _nextInstanceOfTime(10, 0, DateTime.saturday),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  // Schedule hydration reminder
  Future<void> scheduleHydrationReminder() async {
    if (!_initialized) await initialize();

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'hydration',
      'Hydration Reminder',
      channelDescription: 'Stay hydrated while cooking',
      importance: Importance.low,
      priority: Priority.low,
      showWhen: true,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFF88D8B0),
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: false,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Schedule every 2 hours during cooking time (10 AM to 8 PM)
    for (int hour = 10; hour <= 20; hour += 2) {
      await _notifications.zonedSchedule(
        10 + hour, // Unique ID for each notification
        'Stay Hydrated! 💧',
        'Don\'t forget to drink water while cooking!',
        _nextInstanceOfTime(hour, 0),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    }
  }

  // Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  // Cancel specific notification
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  // Get pending notifications
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }

  // Helper method to get next instance of specific time
  tz.TZDateTime _nextInstanceOfTime(int hour, int minute, [int? weekday]) {
    final now = DateTime.now();
    var scheduledDate = tz.TZDateTime.from(now, tz.getLocation('UTC'));
    
    scheduledDate = tz.TZDateTime(scheduledDate.location, scheduledDate.year, scheduledDate.month, 
        scheduledDate.day, hour, minute);
    
    if (weekday != null) {
      // Find next occurrence of the specified weekday
      while (scheduledDate.weekday != weekday) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }
    }
    
    if (scheduledDate.isBefore(now)) {
      if (weekday != null) {
        scheduledDate = scheduledDate.add(const Duration(days: 7));
      } else {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }
    }
    
    return scheduledDate;
  }
}

// Initialize timezone data
void initializeTimeZones() {
  tz.initializeTimeZones();
}
