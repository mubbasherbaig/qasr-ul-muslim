import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quranic_words/Screens/Home/home_screen.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../Models/surah_repo.dart';
import '../Models/words_data.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  // Fetch content from the json file
  Future<void> readJson() async {
    // KEEP allah loading
    if (allah.isEmpty) {
      final String responseA = await rootBundle.loadString('assets/json/allah.json');
      final dataA = await json.decode(responseA);
      setState(() {
        allah = dataA["allah"];
      });
    }

    // KEEP bsm loading
    if (bsm.isEmpty) {
      final String responseBsm = await rootBundle.loadString('assets/json/bsm.json');
      final dataBsm = await json.decode(responseBsm);
      setState(() {
        bsm = dataBsm["bsm"];
      });
    }
  }

  @override
  void initState() {
    getUSerData();
    readJson();
    SurahRepository.fetchAllSurahs();
    super.initState();
  }

  getUSerData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    sname = prefs.getString('qasrulMuslimname');
    sgender = prefs.getString('qasrulMuslimgender');
    language = prefs.getString('qasrulMuslimtrans');
    liststyle = prefs.getString('qasrulMuslimlist');
    // listFav = prefs.getStringList('qasrulMuslimFav');

    fav = listFav!
        .map((item) => FavouriteWordData.fromMap(json.decode(item)))
        .toList();

    sname == ' ' || sname == null
        ? await prefs.setString("qasrulMuslimname", ' ')
        : await prefs.setString("qasrulMuslimname", sname!);

    sgender == '' || sgender == null
        ? await prefs.setString("qasrulMuslimgender", 'Boy')
        : await prefs.setString("qasrulMuslimgender", sgender!);

    language == '' || language == null
        ? await prefs.setString("qasrulMuslimtrans", 'Urdu')
        : await prefs.setString("qasrulMuslimtrans", language!);

    liststyle == '' || liststyle == null
        ? await prefs.setString("qasrulMuslimlist", 'Swipe')
        : await prefs.setString("qasrulMuslimlist", liststyle!);

    // listFav!.isEmpty
    //     ? await prefs.setStringList("qasrulMuslimFav", [])
    //     : await prefs.setStringList("qasrulMuslimFav", listFav!);

    setState(() {
      sname = prefs.getString('qasrulMuslimname');
      sgender = prefs.getString('qasrulMuslimgender');
      language = prefs.getString('qasrulMuslimtrans');
      liststyle = prefs.getString('qasrulMuslimlist');
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: red,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                // Text('مرحبا',
                //     style: TextStyle(
                //       fontSize: size.width * 0.2,
                //       color: Colors.red.shade300,
                //       fontFamily: 'Noor e Hina',
                //     )),
                Text('مرحبا',
                    style: TextStyle(
                      fontSize: size.width * 0.208,
                      color: white,
                      fontFamily: 'Noor e Hina',
                      shadows: [
                        Shadow(
                          blurRadius: 30.0, // shadow blur
                          color: yelloww, // shadow color
                          offset: const Offset(
                              0.0, 0.0), // how much shadow will be shown
                        ),
                      ],
                    )),
                Text('مرحبا',
                    style: TextStyle(
                      fontSize: size.width * 0.208,
                      color: white,
                      fontFamily: 'Noor e Hina',
                      shadows: [
                        Shadow(
                          blurRadius: 20.0, // shadow blur
                          color: white, // shadow color
                          offset: const Offset(
                              0.0, 0.0), // how much shadow will be shown
                        ),
                      ],
                    )),

                Image.asset('assets/img/welcomekids.png'),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SizedBox(
                width: double.infinity,
                height: size.height * 0.07,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomeScreen()),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: Shimmer.fromColors(
                    highlightColor: red,
                    baseColor: white,
                    child: Text(
                      "Let's Go",
                      style: TextStyle(fontSize: size.width * 0.05),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: yelloww, foregroundColor: white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
