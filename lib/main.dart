import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quranic_words/Screens/welcom.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_preview/device_preview.dart';
import 'constants.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  getLoc();
  // getAdress();
  // await Firebase.initializeApp();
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
