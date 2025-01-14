import 'package:adhan/adhan.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../QasrulMuslim/calendar.dart';
import '../QasrulMuslim/compass.dart';
import '../../constants.dart';
import '../QasrulMuslim/fav_words.dart';

class TimeHomeScreen extends StatefulWidget {
  const TimeHomeScreen({super.key});

  @override
  State<TimeHomeScreen> createState() => _TimeHomeScreenState();
}

class _TimeHomeScreenState extends State<TimeHomeScreen> {
  getCurrentCoord() async {
    lat != null && long != null
        ? setState(() {
            myCoordinates = Coordinates(lat!, long!);

            // myCoordinates = Coordinates(24.7136, 46.6753);
            params = CalculationMethod.umm_al_qura.getParameters();
            params.madhab = Madhab.hanafi;
            prayerTimes = PrayerTimes.today(myCoordinates, params);
          })
        : getLoc();
  }

  @override
  void initState() {
    super.initState();
    getCurrentCoord();
    timeLeft();
    upcomingPrayer();
    timeforcurrentPrayer();
  }

  List<String> getPrayer() {
    final sunnahTimes = SunnahTimes(prayerTimes);
    final prayers = [
      DateFormat.jm().format(prayerTimes.fajr),
      DateFormat.jm().format(prayerTimes.sunrise),
      DateFormat.jm().format(prayerTimes.dhuhr),
      DateFormat.jm().format(prayerTimes.asr),
      DateFormat.jm().format(prayerTimes.maghrib),
      DateFormat.jm().format(prayerTimes.isha),
      DateFormat.jm().format(sunnahTimes.lastThirdOfTheNight),
    ];
    return prayers;
  }

  String upcomingPrayer() {
    String prayer = '';

    if (prayerTimes.currentPrayer().toString().contains('isha') &&
        DateTime.now().isBefore(prayerTimes.fajr)) {
      prayer = 'Fajr';
    } else if (DateTime.now().isAfter(prayerTimes.sunrise) &&
        DateTime.now().isBefore(prayerTimes.dhuhr)) {
      prayer = 'Dhuhr';
    } else {
      prayer = prayerTimes.nextPrayer().toString().split('.').last.capitalize();
    }
    return prayer;
  }

  String currentPrayer() {
    return prayerTimes.currentPrayer().toString().split('.').last.capitalize();
  }

  String timeforcurrentPrayer() {
    return "prayerTimes.timeForPrayer().toString().split('.').last.capitalize()";
  }

  timeLeft() {
    DateTime a = prayerTimes.maghrib;
    DateTime b = DateTime.now();

    Duration dif = a.difference(b);
    String time = printDuration(dif);
    return time;
  }

  String printDuration(Duration duration) {
    String negativeSign = duration.isNegative ? '-' : '';
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60).abs());
    // String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60).abs());
    return "$negativeSign${twoDigits(duration.inHours)}:$twoDigitMinutes";
    // :$twoDigitSeconds
  }

  final names = ['Fajr', 'Sunrise', 'Duhr', 'Asr', 'Magrib', 'Isha', 'Tahajud'];
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(children: [
              Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18.0),
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: DateTime.now().isAfter(prayerTimes.sunrise) &&
                                  DateTime.now().isBefore(prayerTimes.maghrib)
                              ? <Color>[
                                  Color.fromARGB(255, 255, 229, 172),
                                  Color.fromARGB(255, 252, 183, 33)
                                ]
                              : <Color>[
                                  Color.fromARGB(255, 164, 188, 248),
                                  Color.fromARGB(255, 12, 20, 185)
                                ]),
                      boxShadow: [
                        BoxShadow(
                            color: DateTime.now()
                                        .isAfter(prayerTimes.sunrise) &&
                                    DateTime.now().isBefore(prayerTimes.maghrib)
                                ? Colors.amber.shade600.withOpacity(0.2)
                                : Colors.blue.shade800.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 5,
                            offset: const Offset(0.0, 2.0)),
                      ],
                      image: DecorationImage(
                          fit: BoxFit.fill,
                          image: DateTime.now().isAfter(prayerTimes.sunrise) &&
                                  DateTime.now().isBefore(prayerTimes.maghrib)
                              ? AssetImage('assets/img/mosqueSun.png')
                              : AssetImage('assets/img/mosqueMoon.png'))),
                  width: double.infinity,
                  height: size.height * 0.15,
                  child: SizedBox(
                      width: double.infinity,
                      child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            '${currentPrayer()} ends in',
                                            style: TextStyle(
                                                fontSize: size.width * 0.05),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Text(
                                          '${timeLeft()}',
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                              fontSize: size.width * 0.04),
                                        )
                                      ]),
                                ),
                                Flexible(
                                    child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                      Text(
                                        'Upcoming',
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color: DateTime.now().isAfter(
                                                        prayerTimes.sunrise) &&
                                                    DateTime.now().isBefore(
                                                        prayerTimes.maghrib)
                                                ? black
                                                : white,
                                            fontSize: size.width * 0.04),
                                      ),
                                      Text(upcomingPrayer(),
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                              color: DateTime.now().isAfter(
                                                          prayerTimes
                                                              .sunrise) &&
                                                      DateTime.now().isBefore(
                                                          prayerTimes.maghrib)
                                                  ? black
                                                  : white,
                                              fontSize: size.width * 0.05))
                                    ]))
                              ])))),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                Column(
                  children: [
                    Container(
                        decoration: BoxDecoration(
                            color: red.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const FavouriteWords()));
                                },
                                icon: Icon(CupertinoIcons.heart_fill,
                                    color: red, size: size.width * 0.1)))),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text('Favourites', style: TextStyle(color: red)),
                    )
                  ],
                ),
                SizedBox(width: 10),
                Column(
                  children: [
                    Container(
                        decoration: BoxDecoration(
                            color: torquise.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const CompassScreen()));
                                },
                                icon: Icon(CupertinoIcons.compass,
                                    color: torquise, size: size.width * 0.1)))),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text('Qiblah Compass',
                          style: TextStyle(color: torquise)),
                    )
                  ],
                ),
                SizedBox(width: 10),
                Column(children: [
                  Container(
                      decoration: BoxDecoration(
                          color: orange.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: IconButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const CalenderScreen()));
                            },
                            icon: Icon(CupertinoIcons.calendar_today,
                                color: orange, size: size.width * 0.1)),
                      )),
                  Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text('Calendar', style: TextStyle(color: orange)))
                ])
              ]),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Prayer Timimgs , $placeUser',
                    style: TextStyle(fontSize: size.width * 0.05),
                  ),
                ),
              ),
              SizedBox(
                  height: size.height * 0.35,
                  width: double.infinity,
                  child: ListView.builder(
                      itemCount: names.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(children: [
                          Container(
                              decoration: BoxDecoration(
                                  color: prayerColor[index],
                                  borderRadius: BorderRadius.circular(10)),
                              child: Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          '${names[index]} : ',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: size.width * 0.05),
                                        ),
                                        Flexible(
                                          child: Text(
                                              getPrayer().elementAt(index),
                                              style: TextStyle(
                                                  fontSize: size.width * 0.05),
                                              overflow: TextOverflow.ellipsis),
                                        )
                                      ]))),
                          SizedBox(height: 7)
                        ]);
                      }))
            ])));
  }
}
