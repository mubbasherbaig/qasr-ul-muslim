import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranic_words/Screens/translation.dart';
import '../constants.dart';

class SurahScreen extends StatefulWidget {
  const SurahScreen({super.key});

  @override
  State<SurahScreen> createState() => _SurahScreenState();
}

class _SurahScreenState extends State<SurahScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: orange,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: size.width,
                color: orange,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(8, 20, 8, 0),
                      height: size.height * 0.13,
                      width: size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: white,
                              )),
                          Text('Surahs',
                              style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: size.width * 0.055)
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
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            'assets/img/orange.png',
                            width: size.width * 0.8,
                          ),
                          Column(
                            children: [
                              Text(
                                '30 Para',
                                style: TextStyle(
                                    color: black,
                                    fontWeight: FontWeight.w800,
                                    fontSize: size.width * 0.07),
                              ),
                              Text(
                                'عَمَّ يَتَسَاءَلُونَ',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: black,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Noor e Hina',
                                    fontSize: size.width * 0.08),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: 37,
                          itemBuilder: (BuildContext context, int i) {
                            return InkWell(
                              onTap: () {
                                print(
                                    'Opening surah ${78 + i}, file length: ${surahfiles[i].length}');
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SurahTranslation(
                                      surahNo: 78 + i,
                                      color: surahColor[i],
                                      file: surahfiles[i],
                                    ),
                                  ),
                                );
                              },
                              child: Card(
                                color: white,
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                elevation: 4,
                                shadowColor: Colors.grey.withOpacity(0.5),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: white,
                                    border: Border(
                                      right: BorderSide(
                                          width: 6.0, color: surahColor[i]),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          width: size.width,
                                          child: Text(
                                            'سورة ${quran.getSurahNameArabic(78 + i)}',
                                            style: TextStyle(
                                                color: surahColor[i],
                                                fontWeight: FontWeight.w500,
                                                fontFamily: 'Noor e Hina',
                                                fontSize: 30),
                                            textAlign: TextAlign.right,
                                          ),
                                        ),
                                        SizedBox(
                                          width: size.width,
                                          child: Text(
                                            '${78 + i}. ${quran.getSurahName(78 + i)}',
                                            style: TextStyle(
                                                color: black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 20),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return const SizedBox(
                              height: 14,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
