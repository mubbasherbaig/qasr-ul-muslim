import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:quranic_words/Models/conditional_data.dart';
import 'package:quranic_words/Models/conjunc_data.dart';
import 'package:quranic_words/Models/interonounwith_data.dart';
import 'package:quranic_words/Models/makan_data.dart';
import 'package:quranic_words/Models/murakabs_data.dart';
import 'package:quranic_words/Models/nafi_data.dart';
import 'package:quranic_words/Models/preposition_data.dart';
import 'package:quranic_words/Models/prepowithmaa_data.dart';
import 'package:quranic_words/Models/pronoun_data.dart';
import 'package:quranic_words/Models/sentences_data.dart';
import 'package:quranic_words/Models/signs_data.dart';
import 'package:quranic_words/Models/sprated_data.dart';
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
import 'package:quranic_words/Screens/word_details.dart';
import 'package:quranic_words/constants.dart';
import 'package:quranic_words/data.dart';

import '../Models/demospronoun_data.dart';
import '../Models/interonouns_data.dart';
import '../Models/relativepro_data.dart';
import '../Models/withpreposition_data.dart';
import '../Models/zaman_data.dart';
import '../Models_lvl2/adjectives_data.dart';

// ignore: must_be_immutable
class LiquidScreen extends StatefulWidget {
  String urduheading, englishheading;
  final List<dynamic> names;
  LiquidScreen(
      {super.key, required this.urduheading, required this.englishheading, required this.names});

  @override
  State<LiquidScreen> createState() => _LiquidScreenState();
}

class _LiquidScreenState extends State<LiquidScreen> {
  @override
  Widget build(BuildContext context) {
    if (widget.names.isEmpty) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()), // Show loading spinner
      );
    }
    return LiquidSwipe(
      pages: [
        //Demostrative pronoun
        if (widget.urduheading.compareTo('اسماء اشارہ') == 0)
          for (int i = 0; i < dp.length; i++)
            WordDetail(
              urduheading: dp[i].urduheading,
              engheading: dp[i].engheading,
              subheading: dp[i].subheading,
              color: dp[i].color,
              n: '${i + 1} + 1',
              name: dp[i].name,
              urdu: dp[i].urdu,
              eng: dp[i].eng.capitalize(),
              g: dp[i].g,
            ),

        //Pronouns
        if (widget.urduheading.compareTo(quranTopics[1].topic) == 0)
          for (int i = 0; i < pronoun.length; i++)
            WordDetail(
              urduheading: pronoun[i].urduheading,
              engheading: '',
              subheading: pronoun[i].subheading,
              color: pronoun[i].color,
              n: '${i + 1} + 1',
              name: pronoun[i].name,
              urdu: pronoun[i].urdu,
              eng: pronoun[i].eng.capitalize(),
              g: pronoun[i].g,
            ),

        //Relative
        if (widget.urduheading.compareTo(rp[0].urduheading) == 0)
          for (int i = 0; i < rp.length; i++)
            WordDetail(
              urduheading: rp[i].urduheading,
              engheading: quranTopics[2].eng.capitalize(),
              subheading: rp[i].subheading,
              color: rp[i].color,
              n: '${i + 1} + 1',
              name: rp[i].name,
              urdu: rp[i].urdu,
              eng: rp[i].eng.capitalize(),
              g: rp[i].g,
            ),

        //preposition
        if (widget.urduheading.compareTo(prep[0].urduheading) == 0)
          for (int i = 0; i < prep.length; i++)
            WordDetail(
              urduheading: prep[i].urduheading,
              engheading: quranTopics[3].eng.capitalize(),
              subheading: prep[i].subheading,
              color: prep[i].color,
              n: '${i + 1} + 1',
              name: prep[i].name,
              urdu: prep[i].urdu,
              eng: prep[i].eng.capitalize(),
              g: prep[i].g,
            ),

        //Withpreposition
        if (widget.urduheading.compareTo(quranTopics[4].topic) == 0)
          for (int i = 0; i < withprep.length; i++)
            WordDetail(
              urduheading: withprep[i].urduheading,
              engheading: quranTopics[4].eng.capitalize(),
              subheading: withprep[i].subheading,
              color: withprep[i].color,
              n: '${i + 1} + 1',
              name: withprep[i].name,
              urdu: withprep[i].urdu,
              eng: withprep[i].eng.capitalize(),
              g: withprep[i].g,
            ),

        //preposition maa
        if (widget.urduheading.compareTo(prepMaa[0].urduheading) == 0)
          for (int i = 0; i < prepMaa.length; i++)
            WordDetail(
              urduheading: prepMaa[i].urduheading,
              engheading: prepMaa[i].engheading.capitalize(),
              subheading: prepMaa[i].subheading,
              color: prepMaa[i].color,
              n: '${i + 1} + 1',
              name: prepMaa[i].name,
              urdu: prepMaa[i].urdu,
              eng: prepMaa[i].eng.capitalize(),
              g: prepMaa[i].g,
            ),

        //conjunction
        if (widget.urduheading.compareTo(conjunc[0].urduheading) == 0)
          for (int i = 0; i < conjunc.length; i++)
            WordDetail(
              urduheading: conjunc[i].urduheading,
              engheading: quranTopics[6].eng.capitalize(),
              subheading: conjunc[i].subheading,
              color: conjunc[i].color,
              n: '${i + 1} + 1',
              name: conjunc[i].name,
              urdu: conjunc[i].urdu,
              eng: conjunc[i].eng.capitalize(),
              g: conjunc[i].g,
            ),

        //makan
        if (widget.urduheading.compareTo(makan[0].urduheading) == 0)
          for (int i = 0; i < makan.length; i++)
            WordDetail(
              urduheading: makan[i].urduheading,
              engheading: quranTopics[7].eng.capitalize(),
              subheading: makan[i].subheading,
              color: makan[i].color,
              n: '${i + 1} + 1',
              name: makan[i].name,
              urdu: makan[i].urdu,
              eng: makan[i].eng.capitalize(),
              g: makan[i].g,
            ),

        //zaman
        if (widget.urduheading.compareTo(zaman[0].urduheading) == 0)
          for (int i = 0; i < zaman.length; i++)
            WordDetail(
              urduheading: zaman[i].urduheading,
              engheading: quranTopics[8].eng.capitalize(),
              subheading: zaman[i].subheading,
              color: zaman[i].color,
              n: '${i + 1} + 1',
              name: zaman[i].name,
              urdu: zaman[i].urdu,
              eng: zaman[i].eng.capitalize(),
              g: zaman[i].g,
            ),

        //Negative words
        if (widget.urduheading.compareTo(negative[0].urduheading) == 0)
          for (int i = 0; i < negative.length; i++)
            WordDetail(
              urduheading: negative[i].urduheading,
              engheading: quranTopics[9].eng.capitalize(),
              subheading: negative[i].subheading,
              color: negative[i].color,
              n: '${i + 1} + 1',
              name: negative[i].name,
              urdu: negative[i].urdu,
              eng: negative[i].eng.capitalize(),
              g: negative[i].g,
            ),

        //Intero noun
        if (widget.urduheading.compareTo(internoun[0].urduheading) == 0)
          for (int i = 0; i < internoun.length; i++)
            WordDetail(
              urduheading: internoun[i].urduheading,
              engheading: quranTopics[10].eng.capitalize(),
              subheading: internoun[i].subheading,
              color: internoun[i].color,
              n: '${i + 1} + 1',
              name: internoun[i].name,
              urdu: internoun[i].urdu,
              eng: internoun[i].eng.capitalize(),
              g: internoun[i].g,
            ),

        //Intero noun
        if (widget.urduheading.compareTo('اسماء استفہام + حروف جارہ') == 0)
          for (int i = 0; i < internounwithprepo.length; i++)
            WordDetail(
              urduheading: internounwithprepo[i].urduheading,
              engheading: internounwithprepo[i].engheading,
              subheading: internounwithprepo[i].subheading,
              color: internounwithprepo[i].color,
              n: '${i + 1} + 1',
              name: internounwithprepo[i].name,
              urdu: internounwithprepo[i].urdu,
              eng: internounwithprepo[i].eng.capitalize(),
              g: internounwithprepo[i].g,
            ),

        //conditional
        if (widget.urduheading.compareTo(cond[0].urduheading) == 0)
          for (int i = 0; i < cond.length; i++)
            WordDetail(
              urduheading: cond[i].urduheading,
              engheading: quranTopics[12].eng.capitalize(),
              subheading: cond[i].subheading,
              color: cond[i].color,
              n: '${i + 1} + 1',
              name: cond[i].name,
              urdu: cond[i].urdu,
              eng: cond[i].eng.capitalize(),
              g: cond[i].g,
            ),

        //seprated words
        if (widget.urduheading.compareTo(seprated[0].urduheading) == 0)
          for (int i = 0; i < seprated.length; i++)
            WordDetail(
              urduheading: seprated[i].urduheading,
              engheading: quranTopics[13].eng.capitalize(),
              subheading: seprated[i].subheading,
              color: colors[i],
              n: '${i + 1} + 1',
              name: seprated[i].name,
              urdu: seprated[i].urdu,
              eng: seprated[i].eng.capitalize(),
              g: seprated[i].g,
            ),

        //seprated words
        if (widget.urduheading.compareTo('مرکب اضافی') == 0)
          for (int i = 0; i < izafi.length; i++)
            WordDetail(
              urduheading: izafi[i].urduheading,
              engheading: quranTopics[14].eng.capitalize(),
              subheading: izafi[i].subheading,
              color: colors[i],
              n: '${i + 1} + 1',
              name: izafi[i].name,
              urdu: izafi[i].urdu,
              eng: izafi[i].eng,
              g: izafi[i].g,
            ),

//         //seprated words
        if (widget.urduheading.compareTo(ishari[0].urduheading) == 0)
          for (int i = 0; i < ishari.length; i++)
            WordDetail(
              urduheading: ishari[i].urduheading,
              engheading: quranTopics[15].eng.capitalize(),
              subheading: ishari[i].subheading,
              color: colors[i],
              n: '${i + 1} + 1',
              name: ishari[i].name,
              urdu: ishari[i].urdu,
              eng: ishari[i].eng.capitalize(),
              g: ishari[i].g,
            ),

// //seprated words
        if (widget.urduheading.compareTo(jarri[0].urduheading) == 0)
          for (int i = 0; i < jarri.length; i++)
            WordDetail(
              urduheading: jarri[i].urduheading,
              engheading: quranTopics[16].eng.capitalize(),
              subheading: jarri[i].subheading,
              color: colors[i],
              n: '${i + 1} + 1',
              name: jarri[i].name,
              urdu: jarri[i].urdu,
              eng: jarri[i].eng.capitalize(),
              g: jarri[i].g,
            ),

//         //seprated words
        if (widget.urduheading.compareTo(tausefi[0].urduheading) == 0)
          for (int i = 0; i < tausefi.length; i++)
            WordDetail(
              urduheading: tausefi[i].urduheading,
              engheading: quranTopics[17].eng.capitalize(),
              subheading: tausefi[i].subheading,
              color: colors[i],
              n: '${i + 1} + 1',
              name: tausefi[i].name,
              urdu: tausefi[i].urdu,
              eng: tausefi[i].eng.capitalize(),
              g: tausefi[i].g,
            ),
        //seprated words
        if (widget.urduheading.compareTo('متفرق جملے') == 0)
          for (int i = 0; i < sentences.length; i++)
            WordDetail(
              urduheading: sentences[i].urduheading,
              engheading: quranTopics[18].eng.capitalize(),
              subheading: sentences[i].subheading,
              color: colors[i],
              n: '${i + 1} + 1',
              name: sentences[i].name,
              urdu: sentences[i].urdu,
              eng: sentences[i].eng,
              g: sentences[i].g,
            ),

        //////////////////////////
        ///---------------------level2
        ///
        //colors
        if (widget.urduheading.compareTo(twoTopics[0].topic) == 0)
          for (int i = 0; i < color.length; i++)
            WordDetail(
              urduheading: twoTopics[0].topic,
              engheading: twoTopics[0].eng.capitalize(),
              subheading: color[i].subheading,
              color: color[i].color,
              n: '${i + 1} + 2',
              name: color[i].name,
              urdu: color[i].urdu,
              eng: color[i].eng.capitalize(),
              g: color[i].g,
            ),

        //fruits
        if (widget.urduheading.compareTo(twoTopics[1].topic) == 0)
          for (int i = 0; i < fruits.length; i++)
            WordDetail(
              urduheading: twoTopics[1].topic,
              engheading: twoTopics[1].eng.capitalize(),
              subheading: fruits[i].subheading,
              color: fruits[i].color,
              n: '${i + 1} + 2',
              name: fruits[i].name,
              urdu: fruits[i].urdu,
              eng: fruits[i].eng.capitalize(),
              g: fruits[i].g,
            ),

        //veg
        if (widget.urduheading.compareTo(twoTopics[2].topic) == 0)
          for (int i = 0; i < veg.length; i++)
            WordDetail(
              urduheading: twoTopics[2].topic,
              engheading: twoTopics[2].eng.capitalize(),
              subheading: veg[i].subheading,
              color: veg[i].color,
              n: '${i + 1} + 2',
              name: veg[i].name,
              urdu: veg[i].urdu,
              eng: veg[i].eng.capitalize(),
              g: veg[i].g,
            ),

        //fire
        if (widget.urduheading.compareTo(twoTopics[3].topic) == 0)
          for (int i = 0; i < fire.length; i++)
            WordDetail(
              urduheading: twoTopics[3].topic,
              engheading: twoTopics[3].eng.capitalize(),
              subheading: fire[i].subheading,
              color: fire[i].color,
              n: '${i + 1} + 2',
              name: fire[i].name,
              urdu: fire[i].urdu,
              eng: fire[i].eng.capitalize(),
              g: fire[i].g,
            ),

        //jannah
        if (widget.urduheading.compareTo(twoTopics[4].topic) == 0)
          for (int i = 0; i < jannah.length; i++)
            WordDetail(
              urduheading: twoTopics[4].topic,
              engheading: twoTopics[4].eng.capitalize(),
              subheading: jannah[i].subheading,
              color: jannah[i].color,
              n: '${i + 1} + 2',
              name: jannah[i].name,
              urdu: jannah[i].urdu,
              eng: jannah[i].eng.capitalize(),
              g: jannah[i].g,
            ),

        //animal
        if (widget.urduheading.compareTo(twoTopics[5].topic) == 0)
          for (int i = 0; i < animal.length; i++)
            WordDetail(
              urduheading: twoTopics[5].topic,
              engheading: twoTopics[5].eng.capitalize(),
              subheading: animal[i].subheading,
              color: animal[i].color,
              n: '${i + 1} + 2',
              name: animal[i].name,
              urdu: animal[i].urdu,
              eng: animal[i].eng.capitalize(),
              g: animal[i].g,
            ),

        //body parts
        if (widget.urduheading.compareTo(twoTopics[6].topic) == 0)
          for (int i = 0; i < bodyparts.length; i++)
            WordDetail(
              urduheading: twoTopics[6].topic,
              engheading: twoTopics[6].eng.capitalize(),
              subheading: bodyparts[i].subheading,
              color: bodyparts[i].color,
              n: '${i + 1} + 2',
              name: bodyparts[i].name,
              urdu: bodyparts[i].urdu,
              eng: bodyparts[i].eng.capitalize(),
              g: bodyparts[i].g,
            ),

        //relatives
        if (widget.urduheading.compareTo(twoTopics[7].topic) == 0)
          for (int i = 0; i < relatives.length; i++)
            WordDetail(
              urduheading: twoTopics[7].topic,
              engheading: twoTopics[7].eng.capitalize(),
              subheading: relatives[i].subheading,
              color: relatives[i].color,
              n: '${i + 1} + 2',
              name: relatives[i].name,
              urdu: relatives[i].urdu,
              eng: relatives[i].eng.capitalize(),
              g: relatives[i].g,
            ),

        //deeds
        if (widget.urduheading.compareTo(twoTopics[8].topic) == 0)
          for (int i = 0; i < deeds.length; i++)
            WordDetail(
              urduheading: twoTopics[8].topic,
              engheading: twoTopics[8].eng.capitalize(),
              subheading: deeds[i].subheading,
              color: deeds[i].color,
              n: '${i + 1} + 2',
              name: deeds[i].name,
              urdu: deeds[i].urdu,
              eng: deeds[i].eng.capitalize(),
              g: deeds[i].g,
            ),

        //blessings
        if (widget.urduheading.compareTo(twoTopics[9].topic) == 0)
          for (int i = 0; i < blessings.length; i++)
            WordDetail(
              urduheading: twoTopics[9].topic,
              engheading: twoTopics[9].eng.capitalize(),
              subheading: blessings[i].subheading,
              color: blessings[i].color,
              n: '${i + 1} + 2',
              name: blessings[i].name,
              urdu: blessings[i].urdu,
              eng: blessings[i].eng.capitalize(),
              g: blessings[i].g,
            ),

        //allah
        if (widget.urduheading.compareTo('اللہ تعالٰی کی صفات') == 0)
          for (int i = 0; i < widget.names.length; i++)
            WordDetail(
              urduheading: 'اللہ تعالٰی کی صفات',
              engheading: 'Attributes of Allah',
              subheading: '',
              color: colors[i % colors.length], // ✅ Prevents index errors
              n: '${i + 1} + 2',
              name: widget.names[i]["name"], // ✅ Firestore data
              urdu: widget.names[i]["urdu"],
              eng: widget.names[i]["english"],
              g: '',
            ),

        if (widget.urduheading.compareTo('صبح و شام اذکار') == 0)
          for (int i = 0; i < widget.names.length; i++)
            WordDetail(
              urduheading: 'صبح و شام اذکار',
              engheading: 'Morning & Evening Azkar',
              subheading: '',
              color: colors[i % colors.length], // ✅ Cycle through colors
              n: '${i + 1}',

              // ✅ Correctly extract data from the map
              name: widget.names[i]["arabic"] ?? "",
              urdu: widget.names[i]["urdu"] ?? "",
              eng: widget.names[i]["english"] ?? "",
              g: widget.names[i]["repeats"] ?? "",
            ),



        //nabi
        if (widget.urduheading.compareTo('نبی ﷺ کی صفات') == 0)
          for (int i = 0; i < nabi.length; i++)
            WordDetail(
              urduheading: 'نبی ﷺ کی صفات',
              engheading: 'Attributes of Mohammad (SAW)',
              subheading: '',
              color: colors[i],
              n: '${i + 1} + 2',
              name: nabi[i]["name"],
              urdu: nabi[i]["urdu"],
              eng: nabi[i]["english"],
              g: '',
            ),

        //adejctives
        if (widget.urduheading.compareTo('صفات') == 0)
          for (int i = 0; i < adjectives.length; i++)
            WordDetail(
              urduheading: twoTopics[11].topic,
              engheading: twoTopics[11].eng.capitalize(),
              subheading: adjectives[i].subheading,
              color: adjectives[i].color,
              n: '${i + 1} + 2',
              name: adjectives[i].name,
              urdu: adjectives[i].urdu,
              eng: adjectives[i].eng.capitalize(),
              g: adjectives[i].g,
            ),

        //signs
        if (widget.urduheading.compareTo(signs[0].urduheading) == 0)
          for (int i = 0; i < signs.length; i++)
            WordDetail(
              urduheading: signs[i].urduheading,
              engheading: twoTopics[12].eng.capitalize(),
              subheading: signs[i].subheading,
              color: colors[i],
              n: '${i + 1} + 2',
              name: signs[i].name,
              urdu: signs[i].urdu,
              eng: signs[i].eng.capitalize(),
              g: signs[i].g,
            ),

/////////////lvl3
        //patterns
        if (widget.urduheading.compareTo('ابواب ثلاثی مجرّد') == 0)
          for (int i = 0; i < patterns.length; i++)
            WordDetail(
              urduheading: threeTopics[0].topic,
              engheading: threeTopics[0].eng.capitalize(),
              subheading: patterns[i].subheading,
              color: patterns[i].color,
              n: '${i + 1} + 3',
              name: patterns[i].name,
              urdu: patterns[i].urdu,
              eng: patterns[i].eng.capitalize(),
              g: patterns[i].g,
            ),

        //past
        if (widget.urduheading.compareTo('فعل ماضی') == 0)
          for (int i = 0; i < past.length; i++)
            WordDetail(
              urduheading: threeTopics[1].topic,
              engheading: threeTopics[1].eng.capitalize(),
              subheading: past[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: past[i].name,
              urdu: past[i].urdu,
              eng: past[i].eng.capitalize(),
              g: past[i].g,
            ),

        //present/future
        if (widget.urduheading.compareTo('فعل مضارع') == 0)
          for (int i = 0; i < pfpatterns.length; i++)
            WordDetail(
              urduheading: threeTopics[2].topic,
              engheading: threeTopics[2].eng.capitalize(),
              subheading: pfpatterns[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: pfpatterns[i].name,
              urdu: pfpatterns[i].urdu,
              eng: pfpatterns[i].eng.capitalize(),
              g: pfpatterns[i].g,
            ),

        //verb
        if (widget.urduheading.compareTo('ابواب ثلاثی مزید فیہ') == 0)
          for (int i = 0; i < vpatterns.length; i++)
            WordDetail(
              urduheading: threeTopics[3].topic,
              engheading: threeTopics[3].eng.capitalize(),
              subheading: vpatterns[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: vpatterns[i].name,
              urdu: vpatterns[i].urdu,
              eng: vpatterns[i].eng.capitalize(),
              g: vpatterns[i].g,
            ),
        //verb
        if (widget.urduheading.compareTo('مثال واوی/ یائی') == 0)
          for (int i = 0; i < misal.length; i++)
            WordDetail(
              urduheading: threeTopics[4].topic,
              engheading: threeTopics[4].eng.capitalize(),
              subheading: misal[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: misal[i].name,
              urdu: misal[i].urdu,
              eng: misal[i].eng.capitalize(),
              g: misal[i].g,
            ),
        //verb
        if (widget.urduheading.compareTo('اجوف واوی/یائی') == 0)
          for (int i = 0; i < ajwaf.length; i++)
            WordDetail(
              urduheading: threeTopics[5].topic,
              engheading: threeTopics[5].eng.capitalize(),
              subheading: ajwaf[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: ajwaf[i].name,
              urdu: ajwaf[i].urdu,
              eng: ajwaf[i].eng.capitalize(),
              g: ajwaf[i].g,
            ),
        if (widget.urduheading.compareTo('فعل ماضی (معروف)') == 0)
          for (int i = 0; i < pastA.length; i++)
            WordDetail(
              urduheading: threeTopics[6].topic,
              engheading: threeTopics[6].eng.capitalize(),
              subheading: pastA[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: pastA[i].name,
              urdu: pastA[i].urdu,
              eng: pastA[i].eng.capitalize(),
              g: pastA[i].g,
            ),
        if (widget.urduheading.compareTo('فعل ماضی (مجہول)') == 0)
          for (int i = 0; i < pastP.length; i++)
            WordDetail(
              urduheading: threeTopics[7].topic,
              engheading: threeTopics[7].eng.capitalize(),
              subheading: pastP[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: pastP[i].name,
              urdu: pastP[i].urdu,
              eng: pastP[i].eng.capitalize(),
              g: pastP[i].g,
            ),
        if (widget.urduheading.compareTo('فعل مضارع (معروف)') == 0)
          for (int i = 0; i < pfA.length; i++)
            WordDetail(
              urduheading: threeTopics[8].topic,
              engheading: threeTopics[8].eng.capitalize(),
              subheading: pfA[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: pfA[i].name,
              urdu: pfA[i].urdu,
              eng: pfA[i].eng.capitalize(),
              g: pfA[i].g,
            ),
        if (widget.urduheading.compareTo('فعل مضارع (مجہول)') == 0)
          for (int i = 0; i < pfP.length; i++)
            WordDetail(
              urduheading: threeTopics[9].topic,
              engheading: threeTopics[9].eng.capitalize(),
              subheading: pfP[i].subheading,
              color: colors[i],
              n: '${i + 1} + 3',
              name: pfP[i].name,
              urdu: pfP[i].urdu,
              eng: pfP[i].eng.capitalize(),
              g: pfP[i].g,
            ),
      ],
      slideIconWidget: Icon(
        Icons.arrow_back,
        color: black,
      ),
      positionSlideIcon: 0.8,
      enableSideReveal: true,
      waveType: WaveType.liquidReveal,
      ignoreUserGestureWhileAnimating: true,
      enableLoop: false,
    );
  }
}
