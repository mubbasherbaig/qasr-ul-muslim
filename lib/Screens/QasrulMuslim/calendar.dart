import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:quranic_words/constants.dart';

import '../../Models/data.dart';

class CalenderScreen extends StatefulWidget {
  const CalenderScreen({super.key});

  @override
  State<CalenderScreen> createState() => _CalenderScreenState();
}

class _CalenderScreenState extends State<CalenderScreen> {
  String hijriDate = HijriCalendar.now().toFormat("dd MMMM, yyyy");
  String year = DateFormat("yyyy").format(DateTime.now());
  String month = DateFormat.M().format(DateTime.now());
  int date = HijriCalendar.now().lengthOfMonth;
  int currMonth = HijriCalendar.now().hMonth;
  late HijriCalendar v;

  int index = 1;

  int monthLength = HijriCalendar.now().lengthOfMonth;
  int dateToday = HijriCalendar.now().hDay;
  late String startMonthday;
  List<String> spaces = [];
  List<String> cal = [];

  @override
  void initState() {
    startMonthday = DateFormat("E")
        .format(DateTime.now().subtract(Duration(days: dateToday - 1)));
    getCalendar();
    super.initState();
  }

  getDaySpace() {
    if (startMonthday == 'Mon') {
      //
    } else if (startMonthday == 'Tue') {
      for (var i = 0; i < 1; i++) {
        spaces.add('  ');
      }
    } else if (startMonthday == 'Wed') {
      for (var i = 0; i < 2; i++) {
        spaces.add('  ');
      }
    } else if (startMonthday == 'Thu') {
      for (var i = 0; i < 3; i++) {
        spaces.add('  ');
      }
    } else if (startMonthday == 'Fri') {
      for (var i = 0; i < 4; i++) {
        spaces.add('  ');
      }
    } else if (startMonthday == 'Sat') {
      for (var i = 0; i < 5; i++) {
        spaces.add('  ');
      }
    } else if (startMonthday == 'Sun') {
      for (var i = 0; i < 6; i++) {
        spaces.add('  ');
      }
    }
  }

  getLastSpace() {
    if (startMonthday == 'Mon') {
      //
    } else if (startMonthday == 'Tue') {
      for (var i = 0; i < 6; i++) {
        cal.add('    ');
      }
    } else if (startMonthday == 'Wed') {
      for (var i = 0; i < 5; i++) {
        cal.add('    ');
      }
    } else if (startMonthday == 'Thu') {
      for (var i = 0; i < 4; i++) {
        cal.add('    ');
      }
    } else if (startMonthday == 'Fri') {
      for (var i = 0; i < 3; i++) {
        cal.add('    ');
      }
    } else if (startMonthday == 'Sat') {
      for (var i = 0; i < 2; i++) {
        cal.add('    ');
      }
    } else if (startMonthday == 'Sun') {
      for (var i = 0; i < 1; i++) {
        cal.add('    ');
      }
    }
  }

  getCalendar() {
    getDaySpace();
    int c = spaces.length + monthLength;
    int n = spaces.length;
    int x = monthLength;
    if (monthLength == 29) {
      monthLength = 30;
    }

    for (int i = 0; i < c; i++) {
      for (var j = 0; j < spaces.length; j++) {
        if (n > 0) {
          cal.add(spaces[j]);
        }
        n = n - 1;
      }
      for (var k = 0; k < monthLength; k++) {
        if (x > 0) {
          cal.add('${k + 1}');
        }
        x = x - 1;
      }
    }
    getLastSpace();
  }

  String getMonthName(int month) {
    if (month == 1) {
      return 'Muharram';
    } else if (month == 3) {
      return "Rabi' al-awwal";
    } else if (month == 7) {
      return 'Rajab';
    } else if (month == 8) {
      return 'Shaban';
    } else if (month == 9) {
      return 'Ramadan';
    } else if (month == 10) {
      return 'Shawwal';
    } else if (month == 12) {
      return 'Dhul Hijjah';
    } else {
      return '';
    }
  }

  String dates(int i) {
    if (i == 1) {
      return 'st';
    } else if (i == 2) {
      return 'nd';
    } else if (i == 3) {
      return 'rd';
    } else {
      return 'th';
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Islamic Calendar',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Icon(Icons.arrow_back_ios),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(7.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      hijriDate,
                      style: TextStyle(
                        color: black,
                        fontSize: size.width * 0.045,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: size.height * 0.03,
              ),
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: size.height * 0.05,
                    decoration: BoxDecoration(
                      color: orange.withOpacity(0.3),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(7),
                        topLeft: Radius.circular(7),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'M',
                        ),
                        Text(
                          'T',
                        ),
                        Text(
                          'W',
                        ),
                        Text(
                          'T',
                        ),
                        Text(
                          'F',
                        ),
                        Text(
                          'S',
                        ),
                        Text(
                          'S',
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: (Colors.grey[300])!, width: 1),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(7),
                        bottomRight: Radius.circular(7),
                      ),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              for (var i = 0; i < index + 6; i++)
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: dateToday.toString() == cal[i]
                                        ? yelloww
                                        : Colors.transparent,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      cal[i],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: dateToday.toString() == cal[i]
                                            ? torquise
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              for (var i = index + 6; i < index + 13; i++)
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: dateToday.toString() == cal[i]
                                        ? torquise
                                        : Colors.transparent,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      cal[i],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: dateToday.toString() == cal[i]
                                            ? white
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              for (var i = index + 13; i < index + 20; i++)
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: dateToday.toString() == cal[i]
                                        ? torquise
                                        : Colors.transparent,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      cal[i],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: dateToday.toString() == cal[i]
                                            ? white
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              for (var i = index + 20; i < index + 27; i++)
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: dateToday.toString() == cal[i]
                                        ? torquise
                                        : Colors.transparent,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      cal[i],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: dateToday.toString() == cal[i]
                                            ? white
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            for (var i = index + 27; i < index + 34; i++)
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: dateToday.toString() == cal[i]
                                      ? torquise
                                      : Colors.transparent,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    cal[i],
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: dateToday.toString() == cal[i]
                                          ? white
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.02),
              Column(
                children: [
                  // currMonthEvent(),
                  for (int i = 0; i < events.length; i++)
                    if (currMonth == events[i].month)
                      eventRow(context, i, MediaQuery.of(context).size),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Padding eventRow(BuildContext context, int i, Size size) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey[300]!,
          ),
          borderRadius: BorderRadius.circular(7.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${events[i].date}${dates(events[i].date)} ${getMonthName(events[i].month)}',
                  style: TextStyle(
                      color: Colors.grey, fontSize: size.width * 0.03),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    '${events[i].event} $year',
                    style: TextStyle(fontSize: size.width * 0.032),
                  ),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
