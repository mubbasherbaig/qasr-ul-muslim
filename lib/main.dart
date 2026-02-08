import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:quranic_words/Screens/welcom.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_preview/device_preview.dart';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'constants.dart';
import 'hive_data/allah_name.dart';
import 'hive_data/azkar.dart';
import 'hive_data/dua_category.dart';
import 'hive_data/dua_item.dart';
import 'hive_data/hadith_data.dart';
import 'hive_data/prayer_step.dart';
import 'hive_data/quranic_word.dart';
import 'hive_data/rabana_dua.dart';
import 'hive_data/rabi_dua.dart';
import 'hive_data/wudu_data.dart';
import 'Services/realtime_sync_service.dart'; // ⬅️ ADD THIS

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> initializeNotifications() async {
  // Initialize timezone
  tz.initializeTimeZones();

  const AndroidInitializationSettings initializationSettingsAndroid =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings =
  InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeNotifications();

  await Firebase.initializeApp();
  await Hive.initFlutter();

  // Register Hive adapters for each model
  Hive.registerAdapter(AzkarAdapter());
  Hive.registerAdapter(RabanaDuaAdapter());
  Hive.registerAdapter(PrayerStepAdapter());
  Hive.registerAdapter(AllahNameAdapter());
  Hive.registerAdapter(DuaCategoryAdapter());
  Hive.registerAdapter(DuaItemAdapter());
  Hive.registerAdapter(HadithAdapter());
  Hive.registerAdapter(WuduDataAdapter());
  Hive.registerAdapter(WuduStepAdapter());
  Hive.registerAdapter(WuduDuaAdapter());
  Hive.registerAdapter(RabiDuaAdapter());
  Hive.registerAdapter(QuranicWordAdapter());

  await Hive.openBox<Azkar>('azkar_data');
  await Hive.openBox<RabanaDua>('rabana_duas');
  await Hive.openBox<PrayerStep>('prayer_steps');
  await Hive.openBox<AllahName>('names_of_allah');
  await Hive.openBox<DuaCategory>('dua_categories');
  await Hive.openBox<DuaItem>('dua_list');
  await Hive.openBox('hadith_data');
  await Hive.openBox('hadith_surah_data');
  await Hive.openBox('wudu_data');
  await Hive.openBox<RabiDua>('rabi_duas');
  await Hive.openBox('salah_azkar');
  await Hive.openBox('quranic_words_data');
  await Hive.openBox('surah_data');

  // ⬇️ START REAL-TIME SYNC - THIS IS THE MAGIC LINE! ⬇️
  await RealtimeSyncService.initializeAllListeners();
  print("✅ Real-time sync is now active! All changes will sync instantly.");

  getLoc();
  // getAdress();
  await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp],
  );
  SharedPreferences prefs = await SharedPreferences.getInstance();
  sname = prefs.getString('qasrulMuslimname');
  sgender = prefs.getString('qasrulMuslimgender');
  language = prefs.getString('qasrulMuslimtrans');
  liststyle = prefs.getString('qasrulMuslimlist');
  lat = prefs.getDouble('Qlat');
  long = prefs.getDouble('Qlong');
  // listFav = prefs.getStringList('qasrulMuslimFav');

  sname == ' ' || sname == null
      ? await prefs.setString("qasrulMuslimname", ' ')
      : await prefs.setString("qasrulMuslimname", sname!);

  sgender == '' || sgender == null
      ? await prefs.setString("qasrulMuslimgender", 'Boy')
      : await prefs.setString("qasrulMuslimgender", sgender!);

  language == '' || language == null
      ? await prefs.setString("qasrulMuslimtrans", 'Urdu')
      : await prefs.setString("qasrulMuslimtrans", language!);

  sname = prefs.getString('qasrulMuslimname');
  sgender = prefs.getString('qasrulMuslimgender');
  language = prefs.getString('qasrulMuslimtrans');
  liststyle = prefs.getString('qasrulMuslimlist');
  // listFav = prefs.getStringList('qasrulMuslimFav');

  runApp(DevicePreview(
    enabled: true,
    builder: (BuildContext context) => const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ignore: deprecated_member_use
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      // title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: primaryBlack, fontFamily: 'Gilmer'),
      home: const WelcomePage(),
      //  MainScreen(),
    );
  }
}