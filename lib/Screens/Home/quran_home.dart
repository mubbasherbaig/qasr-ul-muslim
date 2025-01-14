import 'package:flutter/material.dart';

import '../../Widgets/home_boxes.dart';
import '../../Widgets/qaida.dart';
import '../levels_screen.dart';
import '../surah_screen.dart';

class QuranHomeScreen extends StatefulWidget {
  const QuranHomeScreen({super.key});

  @override
  State<QuranHomeScreen> createState() => _QuranHomeScreenState();
}

class _QuranHomeScreenState extends State<QuranHomeScreen> {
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
            SizedBox(
                height: size.height * 0.2,
                width: double.infinity,
                child: Align(
                    alignment: Alignment.topRight,
                    child: Image(
                        image: AssetImage('assets/img/childwithquran.png')))),
            SizedBox(height: 50),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ///Quranic Words
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LevelsScreen()),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/quran2.png',
                    engText: 'Quranic Words',
                    urduText: 'کلمات القرآن',
                    color1: const Color.fromARGB(255, 70, 255, 236),
                    color2: const Color.fromARGB(255, 0, 80, 72),
                    shadow: Colors.teal.shade100,
                  )),

              ///Word by word 30 para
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
                    img: 'assets/img/quran1.png',
                    engText: 'Word by Word',
                    urduText: 'عَمَّ يَتَسَاءَلُونَ',
                    color1: Colors.orange.shade100,
                    color2: Colors.orange.shade800,
                    shadow: Colors.orange.withOpacity(0.5),
                  ))
            ]),
            SizedBox(height: size.width * 0.02),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              ///Noorani Qaida
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Qaida(
                                title: 'Noorani Qaida',
                                path:
                                    'assets/file/noorani-qaidah-color-coded-urdu-pdf.pdf',
                              )),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/qaida.png',
                    engText: 'Noorani Qaida',
                    urduText: 'نورانی قاعدہ',
                    color1: const Color.fromARGB(255, 184, 204, 254),
                    color2: const Color.fromARGB(255, 2, 56, 193),
                    shadow: const Color.fromARGB(255, 144, 173, 247),
                  )),

              //Quran 15 lines
              InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Qaida(
                                title: 'Quran (15 lines)',
                                path:
                                    'assets/file/quran-kingfahad_compressed.pdf',
                              )),
                    );
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/alquran.png',
                    engText: 'Quran (15 lines)',
                    urduText: 'القرآن',
                    color1: const Color.fromARGB(255, 249, 189, 185),
                    color2: const Color.fromARGB(255, 184, 15, 3),
                    shadow: Colors.red.withOpacity(0.3),
                  ))
            ]),
          ]),
        ),
      ),
    );
  }
}
