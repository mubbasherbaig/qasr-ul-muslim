import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:quranic_words/Models/conditional_data.dart';
import 'package:quranic_words/Models/conjunc_data.dart';
import 'package:quranic_words/Models/demospronoun_data.dart';
import 'package:quranic_words/Models/interonouns_data.dart';
import 'package:quranic_words/Models/interonounwith_data.dart';
import 'package:quranic_words/Models/makan_data.dart';
import 'package:quranic_words/Models/murakabs_data.dart';
import 'package:quranic_words/Models/nafi_data.dart';
import 'package:quranic_words/Models/preposition_data.dart';
import 'package:quranic_words/Models/prepowithmaa_data.dart';
import 'package:quranic_words/Models/relativepro_data.dart';
import 'package:quranic_words/Models/sentences_data.dart';
import 'package:quranic_words/Models/signs_data.dart';
import 'package:quranic_words/Models/sprated_data.dart';
import 'package:quranic_words/Models/withpreposition_data.dart';
import 'package:quranic_words/Models/words_data.dart';
import 'package:quranic_words/Models/zaman_data.dart';
import 'package:quranic_words/Models_lvl2/adjectives_data.dart';
import 'package:quranic_words/Models_lvl2/animals.dart';
import 'package:quranic_words/Models_lvl2/blessings.dart';
import 'package:quranic_words/Models_lvl2/bodyparts.dart';
import 'package:quranic_words/Models_lvl2/colors.dart';
import 'package:quranic_words/Models_lvl2/deeds.dart';
import 'package:quranic_words/Models_lvl2/fire.dart';
import 'package:quranic_words/Models_lvl2/fruits.dart';
import 'package:quranic_words/Models_lvl2/jannah.dart';
import 'package:quranic_words/Models_lvl2/relatives.dart';
import 'package:quranic_words/Models_lvl2/veg.dart';
import 'package:quranic_words/Models_lvl3/active_passive.dart';
import 'package:quranic_words/Models_lvl3/ajwaf.dart';
import 'package:quranic_words/Models_lvl3/misal.dart';
import 'package:quranic_words/Models_lvl3/past_tense.dart';
import 'package:quranic_words/Models_lvl3/patterns.dart';
import 'package:quranic_words/Models_lvl3/present_future.dart';
import 'package:quranic_words/Models_lvl3/verb.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/pronoun_data.dart';
import '../constants.dart';
import '../data.dart';

class ScrollList extends StatefulWidget {
  final String urduheading, englishheading, level;
  final List<dynamic> file;
  final Color c;
  const ScrollList(
      {super.key,
      required this.urduheading,
      required this.englishheading,
      required this.file,
      required this.c,
      required this.level});

  @override
  State<ScrollList> createState() => _ScrollListState();
}

class _ScrollListState extends State<ScrollList> {
  late SharedPreferences sp;

  loadSharedPreferences() async {
    sp = await SharedPreferences.getInstance();
  }

  int current = 0;
  final CarouselSliderController controller = CarouselSliderController();
  bool selected = false;
  String urdu = '', eng = '', sub = '';

  @override
  void initState() {
    loadSharedPreferences();
    super.initState();
    if (widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0) {
      setState(() {
        urdu = 'اللہ تعالٰی کی صفات';
        eng = 'Attributes of Allah';
        sub = '';
      });
    } else {
      setState(() {
        urdu = widget.file[0].urduheading;
        eng = widget.file[0].engheading;
        sub = widget.file[0].subheading;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: black,
        centerTitle: true,
        // title: Text(widget.urduheading),
      ),
      body: Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        Column(
          children: [
            Text(
                widget.urduheading.compareTo('اسماء اشارہ قریب و بعید') == 0
                    ? 'اسم اشارہ'
                    : widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                        ? 'اللہ تعالٰی کی صفات'
                        : urdu,
                style: TextStyle(
                    color: black, fontWeight: FontWeight.w800, fontSize: 28)),
            Text(
              widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                  ? 'Attributes of Allah'
                  : eng,
              style: TextStyle(color: black, fontSize: 20),
            ),
            Text(
                widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                    ? ''
                    : sub,
                style: TextStyle(
                    color: black, fontWeight: FontWeight.w600, fontSize: 22)),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //left space
            SizedBox(
              width: size.width * 0.14,
            ),
            //center box of word
            SizedBox(
              height: size.height * 0.7,
              width: size.width * 0.7,
              child: CarouselSlider(
                carouselController: controller,
                options: CarouselOptions(
                    enableInfiniteScroll: false,
                    height: size.height * 0.5,
                    scrollDirection: Axis.vertical,
                    autoPlay: false,
                    enlargeCenterPage: true,
                    viewportFraction: 0.9,
                    onPageChanged: (index, reason) {
                      setState(() {
                        current = index;

                        if (widget.urduheading
                                .compareTo('اللہ تعالٰی کی صفات') ==
                            0) {
                          setState(() {
                            urdu = 'اللہ تعالٰی کی صفات';
                            eng = 'Attributes of Allah';
                            sub = '';
                          });
                        } else {
                          setState(() {
                            urdu = widget.file[index].urduheading;
                            eng = widget.file[index].engheading;
                            sub = widget.file[index].subheading;
                          });
                        }
                      });
                    }),
                items: [
                  if (widget.urduheading.compareTo('اسماء اشارہ') == 0)
                    for (int i = 0; i < dp.length; i++)
                      scrollWidget(dp, i, size),

                  //Pronouns
                  if (widget.urduheading.compareTo(quranTopics[1].topic) == 0)
                    for (int i = 0; i < pronoun.length; i++)
                      scrollWidget(pronoun, i, size),

                  //Relative
                  if (widget.urduheading.compareTo(rp[0].urduheading) == 0)
                    for (int i = 0; i < rp.length; i++)
                      scrollWidget(rp, i, size),

                  //preposition
                  if (widget.urduheading.compareTo(prep[0].urduheading) == 0)
                    for (int i = 0; i < prep.length; i++)
                      scrollWidget(prep, i, size),

                  //Withpreposition
                  if (widget.urduheading.compareTo(quranTopics[4].topic) == 0)
                    for (int i = 0; i < withprep.length; i++)
                      scrollWidget(withprep, i, size),

                  //preposition maa
                  if (widget.urduheading.compareTo(prepMaa[0].urduheading) == 0)
                    for (int i = 0; i < prepMaa.length; i++)
                      scrollWidget(prepMaa, i, size),

                  //conjunction
                  if (widget.urduheading.compareTo(conjunc[0].urduheading) == 0)
                    for (int i = 0; i < conjunc.length; i++)
                      scrollWidget(conjunc, i, size),

                  if (widget.urduheading.compareTo(makan[0].urduheading) == 0)
                    for (int i = 0; i < makan.length; i++)
                      scrollWidget(makan, i, size),

                  if (widget.urduheading.compareTo(zaman[0].urduheading) == 0)
                    for (int i = 0; i < zaman.length; i++)
                      scrollWidget(zaman, i, size),

                  if (widget.urduheading.compareTo(negative[0].urduheading) ==
                      0)
                    for (int i = 0; i < negative.length; i++)
                      scrollWidget(negative, i, size),

                  if (widget.urduheading.compareTo(internoun[0].urduheading) ==
                      0)
                    for (int i = 0; i < internoun.length; i++)
                      scrollWidget(internoun, i, size),

                  //Intero noun
                  if (widget.urduheading
                          .compareTo('اسماء استفہام + حروف جارہ') ==
                      0)
                    for (int i = 0; i < internounwithprepo.length; i++)
                      scrollWidget(internounwithprepo, i, size),

                  //conditional
                  if (widget.urduheading.compareTo(cond[0].urduheading) == 0)
                    for (int i = 0; i < cond.length; i++)
                      scrollWidget(cond, i, size),

                  //signs
                  if (widget.urduheading.compareTo(signs[0].urduheading) == 0)
                    for (int i = 0; i < signs.length; i++)
                      scrollWidget(signs, i, size),

                  //seprated words
                  if (widget.urduheading.compareTo(seprated[0].urduheading) ==
                      0)
                    for (int i = 0; i < seprated.length; i++)
                      scrollWidget(seprated, i, size),

                  if (widget.urduheading.compareTo(izafi[0].urduheading) == 0)
                    for (int i = 0; i < izafi.length; i++)
                      scrollWidget(izafi, i, size),

                  if (widget.urduheading.compareTo(ishari[0].urduheading) == 0)
                    for (int i = 0; i < ishari.length; i++)
                      scrollWidget(ishari, i, size),

                  if (widget.urduheading.compareTo(jarri[0].urduheading) == 0)
                    for (int i = 0; i < jarri.length; i++)
                      scrollWidget(jarri, i, size),

                  if (widget.urduheading.compareTo(tausefi[0].urduheading) == 0)
                    for (int i = 0; i < tausefi.length; i++)
                      scrollWidget(tausefi, i, size),

                  if (widget.urduheading.compareTo(sentences[0].urduheading) ==
                      0)
                    for (int i = 0; i < sentences.length; i++)
                      scrollWidget(sentences, i, size),

                  //////////////////////////
                  ///---------------------level2
                  ///
                  //colors
                  if (widget.urduheading.compareTo(twoTopics[0].topic) == 0)
                    for (int i = 0; i < color.length; i++)
                      scrollWidget(color, i, size),

                  //fruits
                  if (widget.urduheading.compareTo(twoTopics[1].topic) == 0)
                    for (int i = 0; i < fruits.length; i++)
                      scrollWidget(fruits, i, size),

                  //veg
                  if (widget.urduheading.compareTo(twoTopics[2].topic) == 0)
                    for (int i = 0; i < veg.length; i++)
                      scrollWidget(veg, i, size),

                  //fire
                  if (widget.urduheading.compareTo(twoTopics[3].topic) == 0)
                    for (int i = 0; i < fire.length; i++)
                      scrollWidget(fire, i, size),

                  //jannah
                  if (widget.urduheading.compareTo(twoTopics[4].topic) == 0)
                    for (int i = 0; i < jannah.length; i++)
                      scrollWidget(jannah, i, size),

                  //animal
                  if (widget.urduheading.compareTo(twoTopics[5].topic) == 0)
                    for (int i = 0; i < animal.length; i++)
                      scrollWidget(animal, i, size),

                  //body parts
                  if (widget.urduheading.compareTo(twoTopics[6].topic) == 0)
                    for (int i = 0; i < bodyparts.length; i++)
                      scrollWidget(bodyparts, i, size),

                  //relatives
                  if (widget.urduheading.compareTo(twoTopics[7].topic) == 0)
                    for (int i = 0; i < relatives.length; i++)
                      scrollWidget(relatives, i, size),

                  //deeds
                  if (widget.urduheading.compareTo(twoTopics[8].topic) == 0)
                    for (int i = 0; i < deeds.length; i++)
                      scrollWidget(deeds, i, size),

                  //blessings
                  if (widget.urduheading.compareTo(twoTopics[9].topic) == 0)
                    for (int i = 0; i < blessings.length; i++)
                      scrollWidget(blessings, i, size),

                  //allah
                  if (widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0)
                    for (int i = 0; i < allah.length; i++)
                      scrollWidget(allah, i, size),

                  //adejctives
                  if (widget.urduheading.compareTo('صفات') == 0)
                    for (int i = 0; i < adjectives.length; i++)
                      scrollWidget(adjectives, i, size),

                  /////////////lvl3
                  //patterns
                  if (widget.urduheading.compareTo('ابواب ثلاثی مجرّد') == 0)
                    for (int i = 0; i < patterns.length; i++)
                      scrollWidget(patterns, i, size),

                  //past
                  if (widget.urduheading.compareTo('فعل ماضی') == 0)
                    for (int i = 0; i < past.length; i++)
                      scrollWidget(past, i, size),

                  //present/future
                  if (widget.urduheading.compareTo('فعل مضارع') == 0)
                    for (int i = 0; i < pfpatterns.length; i++)
                      scrollWidget(pfpatterns, i, size),

                  //verb
                  if (widget.urduheading.compareTo('ابواب ثلاثی مزید فیہ') == 0)
                    for (int i = 0; i < vpatterns.length; i++)
                      scrollWidget(vpatterns, i, size),

                  //verb
                  if (widget.urduheading.compareTo('مثال واوی/ یائی') == 0)
                    for (int i = 0; i < misal.length; i++)
                      scrollWidget(misal, i, size),

                  //verb
                  if (widget.urduheading.compareTo('اجوف واوی/یائی') == 0)
                    for (int i = 0; i < ajwaf.length; i++)
                      scrollWidget(ajwaf, i, size),

                  if (widget.urduheading.compareTo('فعل ماضی (معروف)') == 0)
                    for (int i = 0; i < pastA.length; i++)
                      scrollWidget(pastA, i, size),

                  if (widget.urduheading.compareTo('فعل ماضی (مجہول)') == 0)
                    for (int i = 0; i < pastP.length; i++)
                      scrollWidget(pastP, i, size),

                  if (widget.urduheading.compareTo('فعل مضارع (معروف)') == 0)
                    for (int i = 0; i < pfA.length; i++)
                      scrollWidget(pfA, i, size),

                  if (widget.urduheading.compareTo('فعل مضارع (مجہول)') == 0)
                    for (int i = 0; i < pfP.length; i++)
                      scrollWidget(pfP, i, size),
                ],
              ),
            ),
            //numbers
            SizedBox(
              height: size.height * 0.7,
              width: size.width * 0.14,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: widget.file.asMap().entries.map((entry) {
                  return InkWell(
                    hoverColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () => controller.animateToPage(entry.key),
                    child: SizedBox(
                      width: 500.0,
                      height: 20.0,
                      child: Center(
                          child: Text(
                        '${entry.key + 1}'.toString(),
                        style: TextStyle(
                            fontWeight: current == entry.key
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: widget.c
                                .withOpacity(current == entry.key ? 1 : 0.4)),
                      )),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        )
      ]),
    );
  }

  Container scrollWidget(List<dynamic> a, int i, Size size) {
    return Container(
      clipBehavior: Clip.hardEdge,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.favorite,
                      color: Colors.white.withOpacity(0),
                    )),
                widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                    ? fav.any((element) =>
                            element.name.compareTo(allah[i]["name"]) == 0)
                        ? IconButton(
                            onPressed: () {
                              setState(() {
                                selected = !selected;
                                fav.removeWhere((element) =>
                                    element.name.compareTo(allah[i]["name"]) ==
                                    0);

                                List<String> usrList = fav
                                    .map((item) => jsonEncode(item.toMap()))
                                    .toList();

                                sp.setStringList("qasrulMuslimFav", usrList);
                              });
                            },
                            icon: Icon(
                              Icons.favorite,
                              color: red,
                            ))
                        : Container()
                    : fav.any(
                            (element) => element.name.compareTo(a[i].name) == 0)
                        ? IconButton(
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
                            icon: Icon(
                              Icons.favorite,
                              color: red,
                            ))
                        : IconButton(
                            onPressed: () {
                              FavouriteWordData l = FavouriteWordData(
                                  level: widget.level,
                                  urduheading: widget.urduheading,
                                  engheading: widget.englishheading,
                                  subheading: widget.urduheading.compareTo(
                                              'اللہ تعالٰی کی صفات') ==
                                          0
                                      ? ''
                                      : a[i].subheading,
                                  name: widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                                      ? allah[i]["name"]
                                      : a[i].name,
                                  urdu: widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                                      ? allah[i]["urdu"]
                                      : a[i].urdu,
                                  eng: widget.urduheading.compareTo(
                                              'اللہ تعالٰی کی صفات') ==
                                          0
                                      ? allah[i]["english"]
                                      : widget.urduheading.compareTo('متفرق جملے') == 0 ||
                                              widget.urduheading.compareTo('مرکب اضافی') ==
                                                  0 ||
                                              widget.urduheading.compareTo(
                                                      'مرکب اشاری') ==
                                                  0 ||
                                              widget.urduheading
                                                      .compareTo('مرکب جاری') ==
                                                  0 ||
                                              widget.urduheading
                                                      .compareTo('مرکب توصیفی') ==
                                                  0
                                          ? a[i].eng
                                          : ((a[i].eng).toString()).capitalize(),
                                  g: widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0 ? '' : a[i].g);
                              setState(() {
                                selected = !selected;
                                fav.add(l);
                              });
                              List<String> usrList = fav
                                  .map((item) => jsonEncode(item.toMap()))
                                  .toList();

                              sp.setStringList("qasrulMuslimFav", usrList);
                            },
                            icon: Icon(
                              Icons.favorite_outline,
                              color: black,
                            )),
              ],
            ),
            Text('${i + 1}.\n', style: TextStyle(fontSize: 20, color: black)),
            Column(
              children: [
                Text(
                  widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                      ? allah[i]["name"]
                      : a[i].name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: black,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Noor e Hina',
                      fontSize: widget.urduheading.compareTo('متفرق جملے') == 0
                          ? 35
                          : 50),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Divider(color: black),
                ),
                Text(
                  widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                      ? allah[i]["urdu"]
                      : a[i].urdu,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: black,
                      fontWeight: FontWeight.w600,
                      fontSize: widget.urduheading.compareTo('متفرق جملے') == 0
                          ? 15
                          : 20),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                      ? allah[i]["english"]
                      : widget.urduheading.compareTo('متفرق جملے') == 0 ||
                              widget.urduheading.compareTo('مرکب اضافی') == 0 ||
                              widget.urduheading.compareTo('مرکب اشاری') == 0 ||
                              widget.urduheading.compareTo('مرکب جاری') == 0 ||
                              widget.urduheading.compareTo('مرکب توصیفی') == 0
                          ? a[i].eng
                          : ((a[i].eng).toString()).capitalize(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: black,
                      fontWeight: FontWeight.w600,
                      fontSize: widget.urduheading.compareTo('متفرق جملے') == 0
                          ? 15
                          : 20),
                ),
                const SizedBox(height: 15),
                Text(
                  widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0
                      ? ''
                      : a[i].g,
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
