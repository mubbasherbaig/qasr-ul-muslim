import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quranic_words/Screens/Settings/translation_lang.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';

// ignore: must_be_immutable
class SurahTranslation extends StatefulWidget {
  int surahNo;
  Color color;
  List<dynamic> file;
  SurahTranslation(
      {super.key,
        required this.surahNo,
        required this.color,
        required this.file});

  @override
  State<SurahTranslation> createState() => _SurahTranslationState();
}

class _SurahTranslationState extends State<SurahTranslation> {
  @override
  void initState() {
    getUSerData();

    super.initState();
  }

  getUSerData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    language = prefs.getString('qasrulMuslimtrans');

    language == '' || language == null
        ? await prefs.setString("qasrulMuslimtrans", 'Urdu')
        : await prefs.setString("qasrulMuslimtrans", language!);
    setState(() {
      language = prefs.getString('qasrulMuslimtrans');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.color,
        elevation: 0,
        centerTitle: true,
        title:
        Text('${widget.surahNo} - ${quran.getSurahName(widget.surahNo)}'),
        actions: [
          IconButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Language()),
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
      body: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: quran.getVerseCount(widget.surahNo),
          itemBuilder: (BuildContext context, int i) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  if (i == 0)
                    Card(
                        color: white,
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        elevation: 4,
                        shadowColor: Colors.grey.withOpacity(0.5),
                        child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: white,
                              border: Border.all(
                                  color: widget.color.withOpacity(0.4),
                                  width: 6.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: Center(
                                child: Text(
                                  quran.basmala,
                                  style: TextStyle(
                                      color: widget.color,
                                      fontFamily: 'Noor e Hina',
                                      fontSize: 30),
                                ),
                              ),
                            ))),
                  // if (i == 0)
                  //   Card(
                  //     color: white,
                  //     clipBehavior: Clip.antiAliasWithSaveLayer,
                  //     elevation: 4,
                  //     shadowColor: Colors.grey.withOpacity(0.5),
                  //     child: Container(
                  //       width: double.infinity,
                  //       decoration: BoxDecoration(
                  //         color: white,
                  //         border: Border.all(
                  //             color: widget.color.withOpacity(0.4), width: 6.0),
                  //       ),
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(16.0),
                  //         child: Column(
                  //           children: [
                  //             Text(
                  //               quran.basmala,
                  //               style: TextStyle(
                  //                   fontWeight: FontWeight.w500,
                  //                   fontFamily: 'Noor e Hina',
                  //                   color: widget.color,
                  //                   fontSize: 30),
                  //               textAlign: TextAlign.center,
                  //             ),
                  //             const Divider(),
                  //             for (int j = 0; j < bsm[i]["ayat"]; j++)
                  //               ListTile(
                  //                 title: Text(
                  //                     language == 'Urdu'
                  //                         ? bsm[i]["words"][j]["urdu"]
                  //                         : bsm[i]["words"][j]["english"],
                  //                     textAlign: TextAlign.right,
                  //                     // maxLines: 3,
                  //                     style: const TextStyle(fontSize: 20)),
                  //                 trailing: Text(
                  //                     ':   ${bsm[i]["words"][j]["arabic"]}',
                  //                     style: TextStyle(
                  //                         fontWeight: FontWeight.w500,
                  //                         fontFamily: 'Noor e Hina',
                  //                         color: widget.color,
                  //                         fontSize: 30)),
                  //               ),
                  //             const Divider(),
                  //             Text(
                  //               language == 'Urdu'
                  //                   ? bsm[i]["ur"]
                  //                   : bsm[i]["eng"],
                  //               textAlign: TextAlign.center,
                  //               style: const TextStyle(fontSize: 20),
                  //             )
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  Card(
                    color: white,
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    elevation: 4,
                    shadowColor: Colors.grey.withOpacity(0.5),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: white,
                        border: Border(
                          right: BorderSide(width: 6.0, color: widget.color),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text(
                              // Concatenate all word-by-word Arabic text with spaces
                              widget.file[i]["words"].map((word) => word["arabic"]).join(" "),
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Noor e Hina',
                                  color: widget.color,
                                  fontSize: 30),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              quran.getVerseEndSymbol(i + 1),
                              style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  // fontFamily: 'Noor e Hina',
                                  color: widget.color,
                                  fontSize: 30),
                              textAlign: TextAlign.center,
                            ),
                            const Divider(),
                            for (int j = 0; j < widget.file[i]["ayat"]; j++)
                              ListTile(
                                subtitle: Text(
                                    language == 'Urdu'
                                        ? widget.file[i]["words"][j]["urdu"]
                                        : widget.file[i]["words"][j]["english"],
                                    textAlign: TextAlign.right,
                                    style:
                                    TextStyle(fontSize: 20, color: black)),
                                trailing: Text(
                                    ':   ${widget.file[i]["words"][j]["arabic"]}',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontFamily: 'Noor e Hina',
                                        color: widget.color,
                                        fontSize: 30)),
                              ),
                            const Divider(),
                            Text(
                              language == 'Urdu'
                                  ? widget.file[i]["ur"]
                                  : widget.file[i]["eng"],
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 20),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
