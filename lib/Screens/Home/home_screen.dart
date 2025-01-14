import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:quranic_words/Screens/Home/dua_home.dart';
import 'package:quranic_words/Screens/Home/hadith_home.dart';
import 'package:quranic_words/Screens/Home/quran_home.dart';
import 'package:quranic_words/Screens/Home/settings_home.dart';
import 'package:quranic_words/Screens/Home/time_home_screen.dart';
import 'package:quranic_words/constants.dart';

import '../../Widgets/my_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String hijriDate = HijriCalendar.now().toFormat("dd, MMMM yyyy");
  int selectedIndex = 0;
  // int barindex = 0;

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  final List<Widget> pages = [
    const QuranHomeScreen(),
    const HadithHomeScreen(),
    const TimeHomeScreen(),
    const DuaHomeScreen(),
    const SettingsHomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(size.height * 0.1),
          child: MyAppBar(index: barindex)),
      body: pages.elementAt(barindex),
      bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Container(
              height: size.height * 0.08,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.1),
              ),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                        onTap: () {
                          setState(() {
                            barindex = 0;
                          });
                        },
                        child: Container(
                            width: size.width * 0.15,
                            height: double.infinity,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                border: Border(
                                    top: BorderSide(
                                        color: barindex == 0
                                            ? torquise
                                            : transparent,
                                        width: 4))),
                            child: Padding(
                                padding: barindex == 0
                                    ? EdgeInsets.all(0)
                                    : EdgeInsets.all(size.height * 0.008),
                                child: barindex == 0
                                    ? Image.asset('assets/img/iconquran.png')
                                    : Image.asset(
                                        'assets/img/grayquran.png')))),
                    InkWell(
                        onTap: () {
                          setState(() {
                            barindex = 1;
                          });
                        },
                        child: Container(
                            width: size.width * 0.15,
                            height: double.infinity,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                border: Border(
                                    top: BorderSide(
                                        color: barindex == 1
                                            ? torquise
                                            : transparent,
                                        width: 4))),
                            child: Padding(
                                padding: barindex == 1
                                    ? EdgeInsets.all(size.height * 0)
                                    : EdgeInsets.all(size.height * 0.008),
                                child: barindex == 1
                                    ? Image.asset('assets/img/iconhadith.png')
                                    : Image.asset(
                                        'assets/img/grayhadith.png')))),
                    InkWell(
                        onTap: () {
                          setState(() {
                            barindex = 2;
                          });
                        },
                        child: Container(
                            width: size.width * 0.18,
                            height: size.width * 0.18,
                            decoration: BoxDecoration(
                                color: white,
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(500),
                                border: Border.all(
                                    color:
                                        barindex == 2 ? torquise : transparent,
                                    width: 3.5),
                                image: DecorationImage(
                                    image:
                                        const AssetImage('assets/img/logo.png'),
                                    fit: BoxFit.contain)))),
                    InkWell(
                        onTap: () {
                          setState(() {
                            barindex = 3;
                          });
                        },
                        child: Container(
                            width: size.width * 0.15,
                            height: double.infinity,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                border: Border(
                                    top: BorderSide(
                                        color: barindex == 3
                                            ? torquise
                                            : transparent, ////////////////
                                        width: 4))),
                            child: Padding(
                                padding: barindex == 3
                                    ? EdgeInsets.all(size.height * 0.008)
                                    : EdgeInsets.all(size.height * 0.015),
                                child: barindex == 3
                                    ? Image.asset('assets/img/icondua.png')
                                    : Image.asset('assets/img/graydua.png')))),
                    InkWell(
                        onTap: () {
                          setState(() {
                            barindex = 4;
                          });
                        },
                        child: Container(
                            width: size.width * 0.15,
                            height: double.infinity,
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                border: Border(
                                    top: BorderSide(
                                        color: barindex == 4
                                            ? torquise
                                            : transparent,
                                        width: 4))),
                            child: Padding(
                              padding: barindex == 4
                                  ? EdgeInsets.all(size.height * 0.003)
                                  : EdgeInsets.all(size.height * 0.01),
                              child: sgender == 'Girl'
                                  ? barindex == 4
                                      ? Image.asset('assets/img/girl.png')
                                      : Image.asset('assets/img/graygirl.png')
                                  : barindex == 4
                                      ? Image.asset('assets/img/boy.png')
                                      : Image.asset('assets/img/grayboy.png'),
                            )))
                  ]))),
    );
  }

//   Padding myBottomBar(Size size, int barindex) {
//     return ;
//   }
// }
}
