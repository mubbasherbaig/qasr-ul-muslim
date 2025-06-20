import 'dart:io';

import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:quranic_words/Models/conditional_data.dart';
import 'package:quranic_words/Models/conjunc_data.dart';
import 'package:quranic_words/Models/interonouns_data.dart';
import 'package:quranic_words/Models/interonounwith_data.dart';
import 'package:quranic_words/Models/makan_data.dart';
import 'package:quranic_words/Models/murakabs_data.dart';
import 'package:quranic_words/Models/nafi_data.dart';
import 'package:quranic_words/Models/preposition_data.dart';
import 'package:quranic_words/Models/prepowithmaa_data.dart';
import 'package:quranic_words/Models/pronoun_data.dart';
import 'package:quranic_words/Models/relativepro_data.dart';
import 'package:quranic_words/Models/sentences_data.dart';
import 'package:quranic_words/Models/signs_data.dart';
import 'package:quranic_words/Models/sprated_data.dart';
import 'package:quranic_words/Models/withpreposition_data.dart';
import 'package:quranic_words/Models/zaman_data.dart';
import 'package:quranic_words/Models_lvl2/adjectives_data.dart';
import 'package:quranic_words/Models_lvl2/animals.dart';
import 'package:quranic_words/Models_lvl2/blessings.dart';
import 'package:quranic_words/Models_lvl2/bodyparts.dart';
import 'package:quranic_words/Models_lvl2/colors.dart';
import 'package:quranic_words/Models_lvl2/deeds.dart';
import 'package:quranic_words/Models_lvl2/fire.dart';
import 'package:quranic_words/Models_lvl2/fruits.dart';
import 'package:quranic_words/Models_lvl2/jannah.dart';
import 'package:quranic_words/Models_lvl2/relatives.dart';
import 'package:quranic_words/Models_lvl2/veg.dart';
import 'package:quranic_words/Models_lvl3/active_passive.dart';
import 'package:quranic_words/Models_lvl3/ajwaf.dart';
import 'package:quranic_words/Models_lvl3/misal.dart';
import 'package:quranic_words/Models_lvl3/past_tense.dart';
import 'package:quranic_words/Models_lvl3/patterns.dart';
import 'package:quranic_words/Models_lvl3/present_future.dart';
import 'package:quranic_words/Models_lvl3/verb.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Models/demospronoun_data.dart';
import 'Models/words_data.dart';

String? sname;
String? sgender;
String? language;
String? liststyle;
double? lat;
double? long;

String? placeUser;

int barindex = 2;

String geoIcon = 'assets/img/Geo_Location_Icon.png';

List<FavouriteWordData> fav = [];

List<String>? listFav = [];

List allah = [];
List nabi = [];
List naba = [];
List naziat = [];
List abasa = [];
List takwir = [];
List infitar = [];
List mutaffifin = [];
List inshiqaq = [];
List buruj = [];
List tariq = [];
List fajar = [];
List balad = [];
List shams = [];
List layl = [];
List dhuha = [];
List inshirah = [];
List tin = [];
List alaq = [];
List qadar = [];

List aala = [];
List ghashiyah = [];
List naas = [];
List falq = [];
List ikhlas = [];
List masad = [];
List nsr = [];
List kafiron = [];
List kosar = [];
List maon = [];
List qurish = [];
List feel = [];
List humazah = [];
List asr = [];
List takasur = [];
List qaariah = [];
List aadiyat = [];
List zilzal = [];
List bayinah = [];
List bsm = [];

Color red = const Color.fromARGB(255, 246, 103, 71); //f66747

Color orange = const Color.fromARGB(255, 255, 160, 82); //#ffa052

Color yellow = const Color.fromARGB(255, 239, 196, 88); //#efc458

Color yelloww = const Color.fromARGB(255, 255, 213, 120);

Color darkyelloww = const Color.fromARGB(255, 252, 196, 75);

Color torquise = const Color.fromARGB(255, 0, 160, 144); //#00a090

Color lighttorquise = const Color.fromARGB(255, 41, 211, 194);

Color darkGreen = const Color.fromARGB(255, 28, 71, 85); //#1c4755

Color transparent = Colors.transparent;
Color logoColor = const Color.fromARGB(255, 255, 191, 9); //#ab2700

Color white = Colors.white;

Color black = Colors.black;

Color listorange = const Color.fromARGB(255, 255, 139, 76);
Color listpink = const Color.fromARGB(255, 242, 102, 172);
Color listpurple = const Color.fromARGB(255, 165, 89, 209);
Color listblue = const Color.fromARGB(255, 44, 125, 225);
Color listGreen = const Color.fromARGB(255, 27, 156, 132);
Color listred = const Color.fromARGB(255, 183, 4, 4);

const MaterialColor primaryBlack = MaterialColor(
  _blackPrimaryValue,
  <int, Color>{
    50: Color(0xFF000000),
    100: Color(0xFF000000),
    200: Color(0xFF000000),
    300: Color(0xFF000000),
    400: Color(0xFF000000),
    500: Color(_blackPrimaryValue),
    600: Color(0xFF000000),
    700: Color(0xFF000000),
    800: Color(0xFF000000),
    900: Color(0xFF000000),
  },
);
const int _blackPrimaryValue = 0xFF000000;

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}

List prayerColor = [
  red.withOpacity(0.3),
  torquise.withOpacity(0.3),
  orange.withOpacity(0.3),
  listpurple.withOpacity(0.3),
  listpink.withOpacity(0.3),
  listblue.withOpacity(0.3),
  listGreen.withOpacity(0.3)
];

List colors = [
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
  red,
  yellow,
  torquise,
  orange,
  darkGreen,
];

List surahColor = [
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
];

List duaColor = [
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
  listpink,
  listorange,
  listGreen,
  listpurple,
  listred,
  listblue,
];
const int startSurahNumber = 78;

List<List<dynamic>> surahfiles = [
  naba,
  naziat,
  abasa,
  takwir,
  infitar,
  mutaffifin,
  inshiqaq,
  buruj,
  tariq,
  aala,
  ghashiyah,
  fajar,
  balad,
  shams,
  layl,
  dhuha,
  inshirah,
  tin,
  alaq,
  qadar,
  bayinah,
  zilzal,
  aadiyat,
  qaariah,
  takasur,
  asr,
  humazah,
  feel,
  qurish,
  maon,
  kosar,
  kafiron,
  nsr,
  masad,
  ikhlas,
  falq,
  naas
];

List<List<dynamic>> wordFiles1 = [
  dp,
  pronoun,
  rp,
  prep,
  withprep,
  prepMaa,
  conjunc,
  makan,
  zaman,
  negative,
  internoun,
  internounwithprepo,
  cond,
  seprated,
  izafi,
  ishari,
  jarri,
  tausefi,
  sentences,
];

List<List<dynamic>> wordFiles2 = [
  color,
  fruits,
  veg,
  fire,
  jannah,
  animal,
  bodyparts,
  relatives,
  deeds,
  blessings,
  // allah,
  adjectives,
  signs
];

List<List<dynamic>> wordFiles3 = [
  patterns,
  past,
  pfpatterns,
  vpatterns,
  misal,
  ajwaf,
  pastA,
  pastP,
  pfA,
  pfP
];

DateTime now = DateTime.now();

dateDifference(DateTime date) {
  if (now.difference(date).inDays == 0) {
    return 'Today';
  } else if (now.difference(date).inDays == 1) {
    return 'Yesterday';
  } else if (now.difference(date).inDays > 1 &&
      now.difference(date).inDays <= 7) {
    return 'Dieser Woche';
  } else if (now.difference(date).inDays > 7 &&
      now.difference(date).inDays <= 30) {
    return 'This Month';
  } else if (now.difference(date).inDays >= 31 &&
      (now.difference(date).inDays <= 61 ||
          now.difference(date).inDays <= 62)) {
    return 'Last Month';
  } else if (now.year == date.year) {
    return 'This Year';
  } else if (now.year != date.year && ((now.year - date.year) == 1)) {
    return 'Last Year';
  } else if (now.year != date.year) {
    return (date.year).toString();
  }
}

Future<bool> hasNetwork() async {
  try {
    final result = await InternetAddress.lookup('example.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } on SocketException catch (_) {
    return false;
  }
}

LocationData? currentPosition;
Location location = Location();

Future<void> getLoc() async {
  bool serviceEnabled;
  PermissionStatus permissionGranted;

  // Check if location service is enabled
  serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) {
      print("Location service is disabled.");
      return;
    }
  }

  // Check and request permission
  permissionGranted = await location.hasPermission();
  if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await location.requestPermission();
    if (permissionGranted != PermissionStatus.granted) {
      print("Location permission denied.");
      return;
    }
  }

  // Get the current location
  LocationData? currentPosition = await location.getLocation();
  if (currentPosition.latitude == null || currentPosition.longitude == null) {
    print("Failed to get location.");
    return;
  }

  // Update latitude and longitude
  lat = currentPosition.latitude!;
  long = currentPosition.longitude!;

  // Save location to SharedPreferences
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setDouble("Qlat", lat!);
  await prefs.setDouble("Qlong", long!);

  print('Location updated: Lat=$lat, Long=$long');

  // Update the UI
  // if (mounted) {
  //   setState(() {});
  // }
}
double kLat = 21.4225;
double kLong = 39.8262;

dynamic myCoordinates;
dynamic params;
dynamic prayerTimes;

final f = DateFormat('dd-MM-yyyy');
String datetime = f.format(DateTime.now());
