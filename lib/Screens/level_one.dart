import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/liquidswipe_one.dart';
import 'package:quranic_words/Screens/scroll_caro.dart';
import 'package:quranic_words/data.dart';

import '../constants.dart';

class LevelOne extends StatefulWidget {
  const LevelOne({super.key});

  @override
  State<LevelOne> createState() => _LevelOneState();
}

class _LevelOneState extends State<LevelOne> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: red,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: size.width,
                color: red,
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
                          Text('Level 1',
                              style: TextStyle(
                                  color: white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: size.width * 0.055)),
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
                            'assets/img/red.png',
                            // height: size.height * 0.2,
                            width: size.width * 0.8,
                          ),
                          Column(
                            children: [
                              Text(
                                'Quranic Words',
                                style: TextStyle(
                                    color: black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 22),
                              ),
                              Text(
                                '\nTopics',
                                style: TextStyle(
                                    color: black,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 22),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: quranTopics.length,
                          itemBuilder: (BuildContext context, int i) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => liststyle == 'Swipe'
                                          ? LiquidScreen(
                                              urduheading: quranTopics[i].topic,
                                              englishheading:
                                                  quranTopics[i].eng, names: wordFiles1[i],
                                            )
                                          : ScrollList(
                                              urduheading: quranTopics[i].topic,
                                              englishheading:
                                                  quranTopics[i].eng,
                                              file: wordFiles1[i],
                                              c: red,
                                              level: '1',
                                            ),
                                    ));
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
                                          width: 6.0,
                                          color: quranTopics[i].color),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          width: size.width,
                                          child: Text(
                                            quranTopics[i].topic,
                                            style: TextStyle(
                                                color: black,
                                                // fontWeight: FontWeight.w500,
                                                fontSize: 22),
                                            textAlign: TextAlign.right,
                                          ),
                                        ),
                                        SizedBox(
                                          width: size.width,
                                          child: Text(
                                            quranTopics[i].eng,
                                            style: TextStyle(
                                                color: black,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 20),
                                            // textAlign: TextAlign.right,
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
