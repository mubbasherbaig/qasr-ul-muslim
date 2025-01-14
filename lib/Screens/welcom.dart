import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quranic_words/Screens/Home/home_screen.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../Models/words_data.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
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
