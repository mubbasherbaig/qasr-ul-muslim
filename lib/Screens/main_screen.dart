import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quranic_words/Models/words_data.dart';
import 'package:quranic_words/Screens/QasrulMuslim/fav_words.dart';
import 'package:quranic_words/Screens/levels_screen.dart';
import 'package:quranic_words/Screens/Settings/settings.dart';
import 'package:quranic_words/Screens/surah_screen.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:convert';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late String newName;
  late String newGender;

  // Fetch content from the json file
  Future<void> readJson() async {
    //allah
    if (allah.isEmpty) {
      final String responseA =
          await rootBundle.loadString('assets/json/allah.json');
      final dataA = await json.decode(responseA);
      setState(() {
        allah = dataA["allah"];
      });
    }

    if (bsm.isEmpty) {
      final String responseBsm =
          await rootBundle.loadString('assets/json/bsm.json');
      final dataBsm = await json.decode(responseBsm);
      setState(() {
        bsm = dataBsm["bsm"];
      });
    }

    if (naba.isEmpty ||
        naas.isEmpty ||
        falq.isEmpty ||
        ikhlas.isEmpty ||
        masad.isEmpty ||
        nsr.isEmpty ||
        kafiron.isEmpty ||
        kosar.isEmpty ||
        maon.isEmpty ||
        qurish.isEmpty ||
        feel.isEmpty ||
        humazah.isEmpty ||
        asr.isEmpty ||
        takasur.isEmpty ||
        qaariah.isEmpty ||
        aadiyat.isEmpty ||
        zilzal.isEmpty ||
        bayinah.isEmpty) {
      //nas
      final String nas = await rootBundle.loadString('assets/json/nas.json');
      final dataN = await json.decode(nas);
      setState(() {
        naas = dataN["naas"];
      });

      //naba
      final String nabaa = await rootBundle.loadString('assets/json/naba.json');
      final dataNaba = await json.decode(nabaa);
      setState(() {
        naba = dataNaba["naba"];
      });

      final String abasaa =
          await rootBundle.loadString('assets/json/abasa.json');
      final dataAbasa = await json.decode(abasaa);
      setState(() {
        abasa = dataAbasa["abasa"];
      });

      final String aalaa = await rootBundle.loadString('assets/json/aala.json');
      final dataaala = await json.decode(aalaa);
      setState(() {
        aala = dataaala["aala"];
      });

      final String burujj =
          await rootBundle.loadString('assets/json/buruj.json');
      final databuruj = await json.decode(burujj);
      setState(() {
        buruj = databuruj["buruj"];
      });

      final String ghashiyahh =
          await rootBundle.loadString('assets/json/ghashiyah.json');
      final dataghashiyahh = await json.decode(ghashiyahh);
      setState(() {
        ghashiyah = dataghashiyahh["ghashiyah"];
      });

      final String infitarr =
          await rootBundle.loadString('assets/json/infitar.json');
      final datainfitarr = await json.decode(infitarr);
      setState(() {
        infitar = datainfitarr["infitar"];
      });

      final String mutaffifinn =
          await rootBundle.loadString('assets/json/mutaffifin.json');
      final datamutaffifinn = await json.decode(mutaffifinn);
      setState(() {
        mutaffifin = datamutaffifinn["mutaffifin"];
      });

      final String naziatt =
          await rootBundle.loadString('assets/json/naziat.json');
      final datanaziatt = await json.decode(naziatt);
      setState(() {
        naziat = datanaziatt["naziat"];
      });

      final String takwirr =
          await rootBundle.loadString('assets/json/takwir.json');
      final datatakwirr = await json.decode(takwirr);
      setState(() {
        takwir = datatakwirr["takwir"];
      });

      final String tariqq =
          await rootBundle.loadString('assets/json/tariq.json');
      final datatariqq = await json.decode(tariqq);
      setState(() {
        tariq = datatariqq["tariq"];
      });

      final String inshiqaqq =
          await rootBundle.loadString('assets/json/inshiqaq.json');
      final datainshiqaqq = await json.decode(inshiqaqq);
      setState(() {
        inshiqaq = datainshiqaqq["inshiqaq"];
      });

      final String fajarr =
          await rootBundle.loadString('assets/json/fajar.json');
      final datafajarr = await json.decode(fajarr);
      setState(() {
        fajar = datafajarr["fajar"];
      });

      final String baladd =
          await rootBundle.loadString('assets/json/balad.json');
      final databaladd = await json.decode(baladd);
      setState(() {
        balad = databaladd["balad"];
      });

      final String shamss =
          await rootBundle.loadString('assets/json/shams.json');
      final datashamss = await json.decode(shamss);
      setState(() {
        shams = datashamss["shams"];
      });

      final String layll = await rootBundle.loadString('assets/json/layl.json');
      final datalayll = await json.decode(layll);
      setState(() {
        layl = datalayll["layl"];
      });

      final String dhuhaa =
          await rootBundle.loadString('assets/json/dhuha.json');
      final datadhuhaa = await json.decode(dhuhaa);
      setState(() {
        dhuha = datadhuhaa["dhuha"];
      });

      final String inshirahh =
          await rootBundle.loadString('assets/json/inshirah.json');
      final datainshirahh = await json.decode(inshirahh);
      setState(() {
        inshirah = datainshirahh["inshirah"];
      });

      final String tinn = await rootBundle.loadString('assets/json/tin.json');
      final datatinn = await json.decode(tinn);
      setState(() {
        tin = datatinn["tin"];
      });

      final String aalaqq =
          await rootBundle.loadString('assets/json/alaq.json');
      final dataaalaqq = await json.decode(aalaqq);
      setState(() {
        alaq = dataaalaqq["alaq"];
      });

      final String qadarr =
          await rootBundle.loadString('assets/json/qadar.json');
      final dataaqadarr = await json.decode(qadarr);
      setState(() {
        qadar = dataaqadarr["qadar"];
      });

      //falq
      final String falqq = await rootBundle.loadString('assets/json/falq.json');
      final dataF = await json.decode(falqq);
      setState(() {
        falq = dataF["falq"];
      });

      //ikhlas
      final String ikhlass =
          await rootBundle.loadString('assets/json/ikhlas.json');
      final dataI = await json.decode(ikhlass);
      setState(() {
        ikhlas = dataI["ikhlas"];
      });

      //masad
      final String masadd =
          await rootBundle.loadString('assets/json/masad.json');
      final dataM = await json.decode(masadd);
      setState(() {
        masad = dataM["masad"];
      });

      //nsr
      final String nsrr = await rootBundle.loadString('assets/json/nsr.json');
      final dataNS = await json.decode(nsrr);
      setState(() {
        nsr = dataNS["nsr"];
      });

      //kafiron
      final String kafironn =
          await rootBundle.loadString('assets/json/kafiron.json');
      final dataKf = await json.decode(kafironn);
      setState(() {
        kafiron = dataKf["kafiron"];
      });

      //kosar
      final String kosarr =
          await rootBundle.loadString('assets/json/kosar.json');
      final dataK = await json.decode(kosarr);
      setState(() {
        kosar = dataK["kosar"];
      });

      // //maon
      final String maonn = await rootBundle.loadString('assets/json/maon.json');
      final dataMa = await json.decode(maonn);
      setState(() {
        maon = dataMa["maon"];
      });

      // //qurish
      final String qurishh =
          await rootBundle.loadString('assets/json/qurish.json');
      final dataQ = await json.decode(qurishh);
      setState(() {
        qurish = dataQ["qurish"];
      });

      // //feel
      final String feell = await rootBundle.loadString('assets/json/feel.json');
      final dataFe = await json.decode(feell);
      setState(() {
        feel = dataFe["feel"];
      });

      // //humazah
      final String humazahh =
          await rootBundle.loadString('assets/json/humazah.json');
      final dataH = await json.decode(humazahh);
      setState(() {
        humazah = dataH["humazah"];
      });

      //asr
      final String asrr = await rootBundle.loadString('assets/json/asr.json');
      final dataAS = await json.decode(asrr);
      setState(() {
        asr = dataAS["asr"];
      });

      // //takasur
      final String takasurr =
          await rootBundle.loadString('assets/json/takasur.json');
      final dataT = await json.decode(takasurr);
      setState(() {
        takasur = dataT["takasur"];
      });

      // //qaariah
      final String qaariahh =
          await rootBundle.loadString('assets/json/qaariah.json');
      final dataQa = await json.decode(qaariahh);
      setState(() {
        qaariah = dataQa["qaariah"];
      });

      // //aadiyat
      final String aadiyath =
          await rootBundle.loadString('assets/json/aadiyat.json');
      final dataaa = await json.decode(aadiyath);
      setState(() {
        aadiyat = dataaa["aadiyat"];
      });

      // //zilzal
      final String zilzalh =
          await rootBundle.loadString('assets/json/zilzal.json');
      final dataZa = await json.decode(zilzalh);
      setState(() {
        zilzal = dataZa["zilzal"];
      });

      // //bayinah
      final String bayinahh =
          await rootBundle.loadString('assets/json/bayinah.json');
      final dataBa = await json.decode(bayinahh);
      setState(() {
        bayinah = dataBa["bayinah"];
      });
    }
  }

  @override
  void initState() {
    getUSerData();
    readJson();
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
        backgroundColor: black,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: size.width,
                color: black,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(8, 20, 8, 0),
                      height: size.height * 0.13,
                      width: size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Qasr Ul Muslim',
                              style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: size.width * 0.055)),
                          Row(
                            children: [
                              IconButton(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const FavouriteWords()));
                                  },
                                  icon: Icon(
                                    Icons.favorite_outline,
                                    color: white,
                                  )),
                              IconButton(
                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SettingsScreen()),
                                    ).then((value) {
                                      setState(() {
                                        sname = sname;
                                        sgender = sgender;
                                      });
                                    });
                                  },
                                  icon: Icon(
                                    Icons.settings_outlined,
                                    color: white,
                                  ))
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: size.height * 0.87,
                width: size.width,
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(20),
                      topLeft: Radius.circular(20)),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: sgender == 'Girl'
                            ? Image.asset('assets/img/girl.png', width: 250)
                            : Image.asset('assets/img/boy.png', width: 250),
                      ),
                      Container(
                        width: size.width,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                                color: Colors.red.withOpacity(0.5),
                                spreadRadius: 1,
                                blurRadius: 8,
                                offset: const Offset(
                                    0, 0.5) // changes position of shadow
                                ),
                          ],
                          color: red,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Asslam o Alikum\n',
                                style: TextStyle(color: white, fontSize: 17),
                              ),
                              sname == ' ' || sname == null
                                  ? const Text(
                                      '(Enter your name from settings)',
                                      style: TextStyle(fontSize: 12),
                                    )
                                  : Text(
                                      sname ?? '',
                                      style: TextStyle(
                                          color: white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18),
                                    )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                          height: size.height * 0.43,
                          child: SingleChildScrollView(
                              child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const LevelsScreen()),
                                      );
                                    },
                                    child: GreenBox(size: size),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SurahScreen()),
                                      );
                                    },
                                    child: QuranBox(size: size),
                                  ),
                                ],
                              ),

                              const SizedBox(
                                height: 20,
                              ),
                              //pdfss
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SurahScreen()),
                                      );
                                    },
                                    child: YellowBox(size: size),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SurahScreen()),
                                      );
                                    },
                                    child: RedBox(size: size),
                                  ),
                                ],
                              ),
                            ],
                          ))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}

class GreenBox extends StatelessWidget {
  const GreenBox({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.45,
      height: size.width * 0.7,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
              color: Colors.teal.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 8,
              offset: const Offset(0, 0.5) // changes position of shadow
              ),
        ],
        color: torquise,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: size.height * 0.2,
              width: size.height * 0.2,
              child: Image.asset(
                'assets/img/quran2.png',
              ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 50,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      child: Text(
                        'Quranic Words',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: white,
                            fontWeight: FontWeight.w500,
                            fontSize: 20),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: Center(
                    child: Text(
                      'کلمات القرآن',
                      style: TextStyle(
                          color: white,
                          fontWeight: FontWeight.w500,
                          fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RedBox extends StatelessWidget {
  const RedBox({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.45,
      height: size.width * 0.7,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
              color: Colors.red.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 8,
              offset: const Offset(0, 0.5) // changes position of shadow
              ),
        ],
        color: red,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: size.height * 0.2,
              width: size.height * 0.2,
              child: Image.asset(
                'assets/img/alquran.png',
              ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 50,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      child: Text(
                        'Quran (15 lines)',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: white,
                            fontWeight: FontWeight.w500,
                            fontSize: 20),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: Center(
                    child: Text(
                      'القرآن',
                      style: TextStyle(
                          color: white,
                          fontWeight: FontWeight.w500,
                          fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class YellowBox extends StatelessWidget {
  const YellowBox({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.45,
      height: size.width * 0.7,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
              color: Colors.yellow.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 8,
              offset: const Offset(0, 0.5) // changes position of shadow
              ),
        ],
        color: yelloww,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: size.height * 0.2,
              width: size.height * 0.2,
              child: Image.asset(
                'assets/img/qaida.png',
              ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 50,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      child: Text(
                        'Noorani Qaida',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: black,
                            fontWeight: FontWeight.w500,
                            fontSize: 20),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 50,
                  child: Center(
                    child: Text(
                      'نورانی قاعدہ',
                      style: TextStyle(
                          color: black,
                          fontWeight: FontWeight.w500,
                          fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuranBox extends StatelessWidget {
  const QuranBox({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: size.width * 0.45,
        height: size.width * 0.7,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: Colors.orange.withOpacity(0.5),
                spreadRadius: 1,
                blurRadius: 8,
                offset: const Offset(0, 0.5) // changes position of shadow
                )
          ],
          color: orange,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                      height: size.height * 0.2,
                      width: size.height * 0.2,
                      child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Image.asset('assets/img/quran1.png'))),
                  Column(children: [
                    SizedBox(
                        height: 50,
                        child: Center(
                            child: Text('Word by Word Surahs',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 20)))),
                    SizedBox(
                        height: 50,
                        child: Center(
                            child: Text('البينة - الناس',
                                style: TextStyle(
                                    color: white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 20))))
                  ])
                ])));
  }
}
