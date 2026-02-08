import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:quranic_words/Screens/liquidswipe_one.dart';
import 'package:quranic_words/Screens/scroll_caro.dart';
import 'package:quranic_words/data.dart';
import '../constants.dart';
import '../Widgets/hive_listener_builder.dart';

class LevelOne extends StatelessWidget {
  const LevelOne({super.key});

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
                          ),
                        ),
                        Text(
                          'Level 1',
                          style: TextStyle(
                            color: white,
                            fontWeight: FontWeight.w800,
                            fontSize: size.width * 0.055,
                          ),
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
                  topLeft: Radius.circular(20),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          'assets/img/red.png',
                          width: size.width * 0.8,
                        ),
                        Column(
                          children: [
                            Text(
                              'Quranic Words',
                              style: TextStyle(
                                color: black,
                                fontWeight: FontWeight.w600,
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              '\nTopics',
                              style: TextStyle(
                                color: black,
                                fontWeight: FontWeight.w800,
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Expanded(
                      child: HiveListenerBuilderUntyped(
                        boxName: 'quranic_words_data',
                        builder: (context, box) {
                          final rawData = box.get('level_1');

                          if (rawData == null) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          final levelData = Map<String, List>.from(rawData as Map);

                          // Map category keys to quranTopics order
                          final categoryKeys = [
                            'demonstrative_pronouns',
                            'pronouns',
                            'relative_pronouns',
                            'prepositions',
                            'prepositions_with_pronouns',
                            'prepositions_with_maa',
                            'conjunctions',
                            'adverbs_of_place',
                            'adverbs_of_time',
                            'negative_words',
                            'interrogative_nouns',
                            'interrogative_nouns_with_prepositions',
                            'conditionals',
                            'separated_words',
                            'fragment_idhafi',
                            'fragment_ishari',
                            'fragment_jarri',
                            'fragment_tauseefi',
                            'sentences',
                          ];

                          return ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: quranTopics.length,
                            itemBuilder: (BuildContext context, int i) {
                              final categoryKey = categoryKeys[i];
                              final categoryData = levelData[categoryKey] ?? [];

                              return InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => liststyle == 'Swipe'
                                          ? LiquidScreen(
                                        urduheading: quranTopics[i].topic,
                                        englishheading: quranTopics[i].eng,
                                        names: categoryData,
                                      )
                                          : ScrollList(
                                        urduheading: quranTopics[i].topic,
                                        englishheading: quranTopics[i].eng,
                                        file: categoryData,
                                        c: red,
                                        level: '1',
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
                                          width: 6.0,
                                          color: quranTopics[i].color,
                                        ),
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
                                                fontSize: 22,
                                              ),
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
                                                fontSize: 20,
                                              ),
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
                              return const SizedBox(height: 14);
                            },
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
      ),
    );
  }
}