import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:quranic_words/Models/words_data.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavouriteWords extends StatefulWidget {
  const FavouriteWords({super.key});

  @override
  State<FavouriteWords> createState() => _FavouriteWordsState();
}

class _FavouriteWordsState extends State<FavouriteWords> {
  int current = 0;
  final CarouselSliderController controller = CarouselSliderController();
  bool selected = false;

  late SharedPreferences sp;

  loadSharedPreferences() async {
    sp = await SharedPreferences.getInstance();
  }

  @override
  void initState() {
    loadSharedPreferences();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text('Favourites'),
      ),
      body: fav.isNotEmpty
          ? Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              SizedBox(
                height: size.height * 0.7,
                child: CarouselSlider(
                  carouselController: controller,
                  options: CarouselOptions(
                      enableInfiniteScroll: false,
                      height: size.height * 0.75,
                      autoPlay: false,
                      enlargeCenterPage: true,
                      viewportFraction: 0.8,
                      onPageChanged: (index, reason) {
                        setState(() {
                          current = index;
                        });
                      }),
                  items: [
                    for (int i = 0; i < fav.length; i++)
                      scrollWidget(fav, i, size),
                  ],
                ),
              ),
              // SizedBox(
              //   height: size.height * 0.15,
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(horizontal: size.width * 0.1),
              //     child: GridView.count(
              //       crossAxisCount:
              //           fav.length >= 20 ? fav.length ~/ 2 : fav.length,
              //       children: fav.asMap().entries.map((entry) {
              //         return GestureDetector(
              //           onTap: () => controller.animateToPage(entry.key),
              //           child: SizedBox(
              //             width: 15.0,
              //             height: 15.0,
              //             child: Center(
              //                 child: Text(
              //               '${entry.key + 1}'.toString(),
              //               style: TextStyle(
              //                   color: black.withOpacity(
              //                       current == entry.key ? 1 : 0.4)),
              //             )),
              //           ),
              //         );
              //       }).toList(),
              //     ),
              //   ),
              // ),
            ])
          : const Center(
              child: Text('No Favourites!'),
            ),
    );
  }

  Container scrollWidget(List<FavouriteWordData> a, int i, Size size) {
    return Container(
      decoration: BoxDecoration(
          color: colors[i].withOpacity(0.3),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            width: 6.0,
            color: colors[i],
          ),
          image: const DecorationImage(
              opacity: 0.15,
              repeat: ImageRepeat.repeat,
              image: AssetImage(
                'assets/img/bg.png',
              ))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Text(
                  'Level ${a[i].level}',
                  style: TextStyle(
                      color: black, fontSize: 20, fontWeight: FontWeight.w600),
                ),
                Text(a[i].urduheading,
                    style: TextStyle(
                        color: black,
                        fontWeight: FontWeight.w800,
                        fontSize: 28)),
                Text(a[i].engheading,
                    style: TextStyle(color: black, fontSize: 20)),
                Text(a[i].subheading,
                    style: TextStyle(
                        color: black,
                        fontWeight: FontWeight.w600,
                        fontSize: 22)),
              ],
            ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Divider(color: colors[i])),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.favorite,
                          color: Colors.white.withOpacity(0))),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          selected = !selected;
                          fav.removeWhere((element) =>
                              element.name.compareTo(a[i].name) == 0);

                          List<String> usrList = fav
                              .map((item) => jsonEncode(item.toMap()))
                              .toList();

                          sp.setStringList("qasrulMuslimFav", usrList);
                        });
                      },
                      icon: Icon(Icons.favorite, color: red))
                ]),
            Text('${i + 1}.\n', style: TextStyle(fontSize: 20, color: black)),
            Column(
              children: [
                Text(a[i].name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: black,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Noor e Hina',
                        fontSize: a[i].urduheading.compareTo('متفرق جملے') == 0
                            ? 35
                            : 50)),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Divider(color: black)),
                Text(
                  a[i].urdu,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: black,
                      fontWeight: FontWeight.w600,
                      fontSize: a[i].urduheading.compareTo('متفرق جملے') == 0
                          ? 15
                          : 20),
                ),
                const SizedBox(height: 20),
                Text(
                  a[i].eng,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: black,
                      fontWeight: FontWeight.w600,
                      fontSize: a[i].urduheading.compareTo('متفرق جملے') == 0
                          ? 15
                          : 20),
                ),
                const SizedBox(height: 15),
                Text(
                  a[i].g,
                  style: TextStyle(color: black, fontSize: 20),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
