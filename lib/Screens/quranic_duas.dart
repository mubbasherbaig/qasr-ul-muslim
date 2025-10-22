import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/rabi_screen.dart';

import '../Models/dua_screens_data.dart';
import '../Widgets/home_boxes.dart';
import 'rabana_screen.dart'; // Updated filename for Rabana screen
// import 'rabbi_screen.dart'; // Updated filename for Rabbi screen

class QuranicDuasScreen extends StatelessWidget {
  const QuranicDuasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
          title: const Text("Quranic Duas"),
          backgroundColor: Colors.teal,
          centerTitle: false,
        ),
        body: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () async {
                    await fetchRabanaData();
                    if (rabanaList.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RabanaCarouselScreen(rabanaList: rabanaList),
                        ),
                      );
                    } else {
                      debugPrint("❌ No data found for Rabbana!");
                    }
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/rabbana.png',
                    engText: 'Rabbana',
                    urduText: 'ربّنا',
                    color1: const Color.fromARGB(255, 255, 234, 202),
                    color2: const Color.fromARGB(255, 239, 159, 0),
                    shadow: const Color.fromARGB(255, 255, 227, 186),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () async {
                    await fetchRabiData();
                    if (rabiList.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RabiCarouselScreen(rabiList: rabiList),
                        ),
                      );
                    } else {
                      debugPrint("❌ No data found for Rabbi!");
                    }
                  },
                  child: HomeBoxes(
                    size: size,
                    img: 'assets/img/rabi.png',
                    engText: 'Rabbi',
                    urduText: 'ربّی',
                    color1: const Color.fromARGB(255, 202, 255, 221),
                    color2: const Color.fromARGB(255, 0, 159, 90),
                    shadow: const Color.fromARGB(255, 186, 255, 227),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
