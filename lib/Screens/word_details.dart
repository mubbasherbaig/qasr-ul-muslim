import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/words_data.dart';

// ignore: must_be_immutable
class WordDetail extends StatefulWidget {
  Color color;
  String urduheading, engheading, subheading, n, name, urdu, eng, g;
  WordDetail(
      {super.key,
      required this.urduheading,
      required this.engheading,
      required this.subheading,
      required this.color,
      required this.n,
      required this.name,
      required this.urdu,
      required this.eng,
      required this.g});

  @override
  State<WordDetail> createState() => _WordDetailState();
}

class _WordDetailState extends State<WordDetail> {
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
      backgroundColor: widget.color,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: size.width * 0.95,
            height: size.height * 0.1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: white,
                    )),
              ],
            ),
          ),
          Text(
            widget.urduheading.compareTo('اسماء اشارہ قریب و بعید') == 0
                ? 'اسم اشارہ'
                : widget.urduheading,
            style: TextStyle(
                color: white, fontWeight: FontWeight.w800, fontSize: 28),
          ),
          Text(
            widget.engheading,
            style: TextStyle(color: white, fontSize: 20),
          ),

          Text(
            widget.subheading,
            style: TextStyle(
                color: white, fontWeight: FontWeight.w600, fontSize: 22),
          ),
          Center(
            child: Container(
              decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    opacity: 0.15,
                    repeat: ImageRepeat.repeat,
                    image: AssetImage(
                      'assets/img/bg.png',
                    ),
                  )),
              child: Container(
                width: size.width * 0.75,
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.favorite,
                                color: Colors.white.withOpacity(0),
                              )),
                          Text(
                            '${widget.n.split('+').first}.\n',
                            style: const TextStyle(fontSize: 20),
                          ),
                          fav.any((element) =>
                                  element.name.compareTo(widget.name) == 0)
                              ? IconButton(
                                  onPressed: () {
                                    setState(() {
                                      selected = !selected;
                                      fav.removeWhere((element) =>
                                          element.name.compareTo(widget.name) ==
                                          0);

                                      List<String> usrList = fav
                                          .map((item) =>
                                              jsonEncode(item.toMap()))
                                          .toList();

                                      sp.setStringList(
                                          "qasrulMuslimFav", usrList);
                                    });
                                  },
                                  icon: Icon(
                                    Icons.favorite,
                                    color: red,
                                  ))
                              : IconButton(
                                  onPressed: () {
                                    FavouriteWordData l = FavouriteWordData(
                                        level: widget.n.split('+').last,
                                        urduheading: widget.urduheading,
                                        engheading: widget.engheading,
                                        subheading: widget.subheading,
                                        name: widget.name,
                                        urdu: widget.urdu,
                                        eng: widget.urduheading
                                                        .compareTo(
                                                            'متفرق جملے') ==
                                                    0 ||
                                                widget.urduheading.compareTo(
                                                        'مرکب اضافی') ==
                                                    0 ||
                                                widget.urduheading.compareTo(
                                                        'مرکب اشاری') ==
                                                    0 ||
                                                widget.urduheading.compareTo(
                                                        'مرکب جاری') ==
                                                    0 ||
                                                widget.urduheading.compareTo(
                                                        'مرکب توصیفی') ==
                                                    0
                                            ? widget.eng
                                            : ((widget.eng).toString())
                                                .capitalize(),
                                        g: widget.g);
                                    setState(() {
                                      selected = !selected;
                                      fav.add(l);
                                    });
                                    List<String> usrList = fav
                                        .map((item) => jsonEncode(item.toMap()))
                                        .toList();

                                    sp.setStringList(
                                        "qasrulMuslimFav", usrList);
                                  },
                                  icon: Icon(
                                    Icons.favorite_outline,
                                    color: black,
                                  )),
                        ],
                      ),
                      Text(
                        widget.name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: black,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Noor e Hina',
                            fontSize: size.width * 0.12),
                      ),
                      const Divider(color: Colors.grey),
                      Text(
                        widget.urdu,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: black,
                            fontWeight: FontWeight.w600,
                            fontSize: 20),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        widget.eng,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: black,
                            fontWeight: FontWeight.w600,
                            fontSize: 20),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        widget.g,
                        style: TextStyle(color: black, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          widget.urduheading.compareTo('متفرق جملے') == 0
              ? Container()
              : Opacity(
                  opacity: 0.9,
                  child: Image.asset(
                    'assets/img/quran1.png',
                    height: size.height * 0.15,
                  ),
                ),
          // const SizedBox(height: 50),
        ],
      ),
    );
  }
}
