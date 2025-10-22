import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adhan/adhan.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'dart:typed_data'; // IMPORTANT: Add this import
import 'dart:async';
import '../../constants.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

class AdhanAlarmSettingsScreen extends StatefulWidget {
  @override
  _AdhanAlarmSettingsScreenState createState() => _AdhanAlarmSettingsScreenState();
}

class _AdhanAlarmSettingsScreenState extends State<AdhanAlarmSettingsScreen> {
  Map<String, bool> adhanSettings = {
    "Fajr": true,
    "Dhuhr": true,
    "Asr": true,
    "Maghrib": true,
    "Isha": true,
  };

  @override
  void initState() {
    super.initState();
    _initializeScreen();
  }

  Future<void> _initializeScreen() async {
    try {
      await _loadSettings();
      await _requestNotificationPermission();
      await _createNotificationChannel();
    } catch (e) {
      print("❌ Initialization error: $e");
    }
  }

  Future<void> _loadSettings() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        adhanSettings.forEach((key, value) {
          adhanSettings[key] = prefs.getBool(key) ?? true;
        });
      });
    } catch (e) {
      print("❌ Error loading settings: $e");
    }
  }

  Future<void> _requestNotificationPermission() async {
    try {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
      flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

      final bool? granted = await androidImplementation?.requestNotificationsPermission();
      if (granted == true) {
        print("✅ Notification permission granted");
      } else {
        print("❌ Notification permission denied");
      }
    } catch (e) {
      print("❌ Permission request error: $e");
    }
  }

  Future<void> _createNotificationChannel() async {
    try {
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'adhan_channel',
        'Adhan Notifications',
        description: 'Prayer time notifications',
        importance: Importance.max,
        sound: RawResourceAndroidNotificationSound('adhan'),
        playSound: true,
        enableVibration: true,
      );

      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);

      print("✅ Notification channel created");
    } catch (e) {
      print("❌ Channel creation error: $e");
    }
  }

  Future<void> _updateSettings(String prayer, bool value) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        adhanSettings[prayer] = value;
      });
      await prefs.setBool(prayer, value);
    } catch (e) {
      print("❌ Settings update error: $e");
    }
  }

  Future<void> scheduleAdhanAlarm(DateTime prayerTime, String prayerName) async {
    try {
      if (!adhanSettings[prayerName]!) return; // Check if the alarm is enabled

      // Don't schedule if prayer time has already passed today
      if (prayerTime.isBefore(DateTime.now())) {
        print("$prayerName time has already passed today");
        return;
      }

      await flutterLocalNotificationsPlugin.zonedSchedule(
        prayerName.hashCode,
        "🕌 Prayer Time",
        "It's time for $prayerName prayer",
        tz.TZDateTime.from(prayerTime, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'adhan_channel',
            'Adhan Notifications',
            channelDescription: 'Prayer time notifications',
            importance: Importance.max,
            priority: Priority.high,
            sound: RawResourceAndroidNotificationSound('adhan'),
            playSound: true,
            enableVibration: true,
            // Remove custom vibration pattern for better compatibility
            fullScreenIntent: true,
            category: AndroidNotificationCategory.alarm,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
      );

      print("✅ $prayerName alarm scheduled for ${prayerTime.toString()}");
    } catch (e) {
      print("❌ Scheduling error for $prayerName: $e");
    }
  }

  Future<void> cancelAllPrayerAlarms() async {
    try {
      await flutterLocalNotificationsPlugin.cancel("Fajr".hashCode);
      await flutterLocalNotificationsPlugin.cancel("Dhuhr".hashCode);
      await flutterLocalNotificationsPlugin.cancel("Asr".hashCode);
      await flutterLocalNotificationsPlugin.cancel("Maghrib".hashCode);
      await flutterLocalNotificationsPlugin.cancel("Isha".hashCode);
      print("🗑️ All previous prayer alarms cancelled");
    } catch (e) {
      print("❌ Cancel alarms error: $e");
    }
  }

  Future<void> setAdhanAlarms() async {
    try {
      // Cancel old alarms first
      await cancelAllPrayerAlarms();

      // Ensure we have location
      if (lat == null || long == null) {
        await getLoc(); // Get current device location
      }

      if (lat == null || long == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("❌ Location not available. Please enable GPS.")),
          );
        }
        return;
      }

      // Get madhab preference
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? madhab = prefs.getString('madhab');

      // Use same coordinates and calculation method as prayer times screen
      final coordinates = Coordinates(lat!, long!);
      final params = CalculationMethod.umm_al_qura.getParameters();
      params.madhab = (madhab == 'shafi') ? Madhab.shafi : Madhab.hanafi;
      final prayerTimes = PrayerTimes.today(coordinates, params);

      // Schedule each prayer
      await scheduleAdhanAlarm(prayerTimes.fajr, "Fajr");
      await scheduleAdhanAlarm(prayerTimes.dhuhr, "Dhuhr");
      await scheduleAdhanAlarm(prayerTimes.asr, "Asr");
      await scheduleAdhanAlarm(prayerTimes.maghrib, "Maghrib");
      await scheduleAdhanAlarm(prayerTimes.isha, "Isha");

      // Setup daily rescheduling
      _setupDailyRescheduling();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("✅ Prayer alarms set successfully!")),
        );
      }
    } catch (e) {
      print("❌ Set alarms error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Error setting alarms: $e")),
        );
      }
    }
  }

  void _setupDailyRescheduling() {
    try {
      // Calculate time until next day at 12:01 AM
      final now = DateTime.now();
      final tomorrow = DateTime(now.year, now.month, now.day + 1, 0, 1);
      final timeUntilMidnight = tomorrow.difference(now);

      // Schedule daily reset
      Timer(timeUntilMidnight, () {
        setAdhanAlarms(); // Reschedule for the new day

        // Set up daily timer for subsequent days
        Timer.periodic(Duration(hours: 24), (timer) {
          setAdhanAlarms();
        });
      });

      print("⏰ Daily rescheduling set up");
    } catch (e) {
      print("❌ Daily scheduling error: $e");
    }
  }

  // CRASH-PROOF TEST FEATURE FOR CLIENT
  Future<void> testAdhanAlarm() async {
    try {
      print("🔔 Starting test alarm...");

      final now = DateTime.now();
      final testTime = now.add(Duration(seconds: 5));

      await flutterLocalNotificationsPlugin.zonedSchedule(
        999, // unique test ID
        "🔔 Test Adhan",
        "This is a test notification - alarm is working!",
        tz.TZDateTime.from(testTime, tz.local),
        NotificationDetails(
          android: AndroidNotificationDetails(
            'adhan_channel',
            'Adhan Notifications',
            channelDescription: 'Prayer time notifications',
            importance: Importance.max,
            priority: Priority.high,
            sound: RawResourceAndroidNotificationSound('adhan'),
            playSound: true,
            enableVibration: true,
            // Removed custom vibration pattern for better compatibility
            fullScreenIntent: true,
            category: AndroidNotificationCategory.alarm,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("🔔 Test alarm will ring in 5 seconds!")),
        );
      }

      print("🔔 Test alarm scheduled successfully");
    } catch (e) {
      print("❌ Test alarm error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("❌ Test failed: ${e.toString()}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Prayer Times")),
      body: Column(
        children: [
          ...adhanSettings.keys.map((prayer) {
            return SwitchListTile(
              title: Text(prayer),
              value: adhanSettings[prayer]!,
              onChanged: (value) => _updateSettings(prayer, value),
            );
          }).toList(),

          // TEST BUTTON FOR CLIENT
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: testAdhanAlarm,
              child: const Text("🔔 Test Alarm (5 seconds)"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            ),
          ),

          ElevatedButton(
            onPressed: setAdhanAlarms,
            child: const Text("Set Adhan Alarms"),
          ),
        ],
      ),
    );
  }
}