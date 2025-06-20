import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adhan/adhan.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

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
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      adhanSettings.forEach((key, value) {
        adhanSettings[key] = prefs.getBool(key) ?? true;
      });
    });
  }

  Future<void> _updateSettings(String prayer, bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      adhanSettings[prayer] = value;
    });
    await prefs.setBool(prayer, value);
  }

  void scheduleAdhanAlarm(DateTime prayerTime, String prayerName) async {
    if (!adhanSettings[prayerName]!) return; // Check if the alarm is enabled

    await flutterLocalNotificationsPlugin.zonedSchedule(
      prayerName.hashCode,
      "Adhan Alarm",
      "It's time for $prayerName",
      tz.TZDateTime.from(prayerTime, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'adhan_channel', 'Adhan Notifications',
          importance: Importance.high,
          priority: Priority.high,
          sound: RawResourceAndroidNotificationSound('adhan'),
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
      UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  void setAdhanAlarms() {
    final coordinates = Coordinates(24.7136, 46.6753); // Example (Riyadh)
    final params = CalculationMethod.muslim_world_league.getParameters();
    final prayerTimes = PrayerTimes.today(coordinates, params);

    scheduleAdhanAlarm(prayerTimes.fajr, "Fajr");
    scheduleAdhanAlarm(prayerTimes.dhuhr, "Dhuhr");
    scheduleAdhanAlarm(prayerTimes.asr, "Asr");
    scheduleAdhanAlarm(prayerTimes.maghrib, "Maghrib");
    scheduleAdhanAlarm(prayerTimes.isha, "Isha");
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
          ElevatedButton(
            onPressed: setAdhanAlarms,
            child: const Text("Set Adhan Alarms"),
          ),
        ],
      ),
    );
  }
}
