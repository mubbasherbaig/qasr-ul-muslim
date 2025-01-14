import 'package:flutter/material.dart';

import '../../Widgets/home_boxes.dart';
import '../../constants.dart';
import '../liquidswipe_one.dart';
import '../scroll_caro.dart';
import '../surah_screen.dart';

class DuaHomeScreen extends StatefulWidget {
  const DuaHomeScreen({super.key});

  @override
  State<DuaHomeScreen> createState() => _DuaHomeScreenState();
}

class _DuaHomeScreenState extends State<DuaHomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ///Wuzu
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SurahScreen()),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/wudu.png',
                    engText: 'Wudu',
                    urduText: 'وضو',
                    color1: const Color.fromARGB(255, 254, 184, 246),
                    color2: const Color.fromARGB(255, 194, 28, 175),
                    shadow: const Color.fromARGB(255, 241, 168, 233),
                  )),

              //Namaz
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SurahScreen()),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/namaz.png',
                    engText: 'Salah',
                    urduText: 'نماز',
                    color1: const Color.fromARGB(255, 221, 184, 254),
                    color2: const Color.fromARGB(255, 99, 2, 184),
                    shadow: const Color.fromARGB(255, 198, 159, 233),
                  ))
            ]),
            SizedBox(height: size.width * 0.02),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ///Wuzu
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SurahScreen()),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/dua.png',
                    engText: 'Daily Duas',
                    urduText: 'دعا',
                    color1: const Color.fromARGB(255, 252, 214, 171),
                    color2: const Color.fromARGB(255, 100, 56, 6),
                    shadow: const Color.fromARGB(255, 189, 141, 87),
                  )),

              //azkar
              InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SurahScreen()));
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/dayazkar.png',
                    engText: 'Morning & Evening Azkar',
                    urduText: 'صبح و شام اذکار',
                    color1: const Color.fromARGB(255, 147, 254, 197),
                    color2: const Color.fromARGB(255, 0, 107, 50),
                    shadow: const Color.fromARGB(255, 123, 208, 196),
                  ))
            ]),
            SizedBox(height: size.width * 0.02),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ///Wuzu
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SurahScreen()),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/rabbana.png',
                    engText: 'Rabbana',
                    urduText: 'ربّنا',
                    color1: const Color.fromARGB(255, 255, 234, 202),
                    color2: const Color.fromARGB(255, 239, 159, 0),
                    shadow: const Color.fromARGB(255, 255, 227, 186)
                        .withOpacity(0.5),
                  )),

              //azkar
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => liststyle == 'Swipe'
                            ? LiquidScreen(
                                urduheading: 'اللہ تعالٰی کی صفات',
                                englishheading: 'Attributes of Allah',
                              )
                            : ScrollList(
                                urduheading: 'اللہ تعالٰی کی صفات',
                                englishheading: 'Attributes of Allah',
                                file: wordFiles2[10],
                                c: orange,
                                level: '3',
                              ),
                      ),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/allah.png',
                    engText: 'Name of Allah',
                    urduText: 'اسماء الحسنیٰ',
                    color1: const Color.fromARGB(255, 173, 228, 250),
                    color2: const Color.fromARGB(255, 1, 74, 103),
                    shadow: const Color.fromARGB(255, 114, 198, 231),
                  ))
            ]),
          ]),
        ),
      ),
    );
  }
}
