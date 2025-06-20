import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Models/dua_screens_data.dart';
import '../../Widgets/home_boxes.dart';
import '../../constants.dart';
import '../azkar_screen.dart';
import '../duas_screen.dart';
import '../liquidswipe_one.dart';
import '../quranic_duas.dart';
import '../rabana_screen.dart';
import '../scroll_caro.dart';
import '../salah_categories.dart';
import '../surah_screen.dart';
import '../wudu_screen.dart';

// Import your service file which contains the fetch functions and global variables
// import 'lib/Models/dua_screens_data.dart'; // <-- update with your actual path

class DuaHomeScreen extends StatefulWidget {
  const DuaHomeScreen({Key? key}) : super(key: key);

  @override
  State<DuaHomeScreen> createState() => _DuaHomeScreenState();
}

class _DuaHomeScreenState extends State<DuaHomeScreen> {
  @override
  void initState() {
    super.initState();
    // Optionally preload some data here:
    // e.g., fetchAllahNames(() { setState(() {}); });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // First row: Wudu & Salah
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  /// Wudu
                  InkWell(
                    onTap: () async {
                      // Retrieve the gender from SharedPreferences.
                      final prefs = await SharedPreferences.getInstance();
                      // Use a default value (e.g., 'Boy') in case the key isn't found.
                      final gender = prefs.getString('qasrulMuslimgender') ?? 'Boy';

                      // Then navigate to the WuduScreen, passing the gender.
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WuduScreen(gender: gender), // Remove 'const' because gender is runtime data.
                        ),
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
                    ),
                  ),
                  // Salah
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SalahAzkarCategoriesScreen(),
                        ),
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
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.width * 0.02),
              // Second row: Dua & Azkar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  /// Duas
                  InkWell(
                    onTap: () async {
                      await fetchDuaData();
                      if (duaCategories.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DuaCategoriesScreen(),
                          ),
                        );
                      } else {
                        print("❌ No categories found!");
                      }
                    },
                    child: HomeBoxes(
                      size: size,
                      img: 'assets/img/dua.png',
                      engText: "Dua",
                      urduText: 'دعا',
                      color1: const Color.fromARGB(255, 252, 214, 171),
                      color2: const Color.fromARGB(255, 100, 56, 6),
                      shadow: const Color.fromARGB(255, 189, 141, 87),
                    ),
                  ),
                  // Azkar
                  InkWell(
                    onTap: () async {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => const Center(child: CircularProgressIndicator()),
                      );

                      final fetchedAzkar = await fetchAzkarData();
                      Navigator.pop(context); // Close the loading dialog

                      // ✅ Convert List<Azkar> to List<Map<String, String>>
                      List<Map<String, String>> convertedAzkarList = fetchedAzkar.map((azkar) => {
                        "arabic": azkar.arabic,
                        "english": azkar.english,
                        "urdu": azkar.urdu,
                        "repeats": azkar.repeats, // Since repeats is a String
                      }).toList();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AzkarCarouselScreen(azkarList: convertedAzkarList),
                        ),
                      );
                    },

                    child: HomeBoxes(
                      size: size,
                      img: 'assets/img/dayazkar.png',
                      engText: 'Morning & Evening Azkar',
                      urduText: 'صبح و شام اذکار',
                      color1: const Color.fromARGB(255, 147, 254, 197),
                      color2: const Color.fromARGB(255, 0, 107, 50),
                      shadow: const Color.fromARGB(255, 123, 208, 196),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.width * 0.02),
              // Third row: Rabana & Attributes of Allah
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  /// Rabana
                  InkWell(
                    onTap: () async {
                      await fetchRabanaData();
                      if (rabanaList.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const QuranicDuasScreen()),
                        );

                      } else {
                        print("❌ No data found for Rabana!");
                      }
                    },
                    child: HomeBoxes(
                      size: size,
                      img: 'assets/img/rabbana.png',
                      engText: 'Quranic Duas',
                      urduText: 'الأدعية القرآنية',
                      color1: const Color.fromARGB(255, 255, 234, 202),
                      color2: const Color.fromARGB(255, 239, 159, 0),
                      shadow: const Color.fromARGB(255, 255, 227, 186),
                    ),
                  ),
                  // Attributes of Allah
                  InkWell(
                    onTap: () async {
                      await fetchAllahNames(() {
                        setState(() {}); // Update UI once data is fetched
                      });
                      if (namesOfAllah.isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => liststyle == 'Swipe'
                                ? LiquidScreen(
                              urduheading: 'اللہ تعالٰی کی صفات',
                              englishheading: 'Attributes of Allah',
                              names: namesOfAllah,
                            )
                                : ScrollList(
                              urduheading: 'اللہ تعالٰی کی صفات',
                              englishheading: 'Attributes of Allah',
                              file: namesOfAllah,
                              c: orange,
                              level: '3',
                            ),
                          ),
                        );
                      } else {
                        print("❌ No data found for Allah Names!");
                      }
                    },
                    child: HomeBoxes(
                      size: size,
                      img: 'assets/img/allah.png',
                      engText: 'Name of Allah',
                      urduText: 'اسماء الحسنیٰ',
                      color1: const Color.fromARGB(255, 173, 228, 250),
                      color2: const Color.fromARGB(255, 1, 74, 103),
                      shadow: const Color.fromARGB(255, 114, 198, 231),
                    ),
                  ),
                ],
              ),
              // Fourth row: Sunnah Surahs & Islamiat
              SizedBox(height: size.width * 0.02),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     /// Sunnah Surahs
              //     InkWell(
              //       onTap: () {
              //         Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => const SurahScreen(),
              //           ),
              //         );
              //       },
              //       child: HomeBoxes(
              //         size: size,
              //         img: 'assets/img/dua.png',
              //         engText: 'Sunnah Surahs',
              //         urduText: 'سنہ سوراۃ',
              //         color1: const Color.fromARGB(255, 252, 214, 171),
              //         color2: const Color.fromARGB(255, 100, 56, 6),
              //         shadow: const Color.fromARGB(255, 189, 141, 87),
              //       ),
              //     ),
              //     // Islamiat
              //     InkWell(
              //       onTap: () {
              //         Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => const SurahScreen(),
              //           ),
              //         );
              //       },
              //       child: HomeBoxes(
              //         size: size,
              //         img: 'assets/img/dayazkar.png',
              //         engText: 'Islamiat',
              //         urduText: 'اسلامیات',
              //         color1: const Color.fromARGB(255, 147, 254, 197),
              //         color2: const Color.fromARGB(255, 0, 107, 50),
              //         shadow: const Color.fromARGB(255, 123, 208, 196),
              //       ),
              //     ),
              //   ],
              // ),
              // SizedBox(height: size.width * 0.02),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     /// Hajj & Umrah
              //     InkWell(
              //       onTap: () {
              //         Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => const SurahScreen(),
              //           ),
              //         );
              //       },
              //       child: HomeBoxes(
              //         size: size,
              //         img: 'assets/img/dua.png',
              //         engText: 'Hajj & Umrah',
              //         urduText: 'حج و عمرہ',
              //         color1: const Color.fromARGB(255, 252, 214, 171),
              //         color2: const Color.fromARGB(255, 100, 56, 6),
              //         shadow: const Color.fromARGB(255, 189, 141, 87),
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
