import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:quranic_words/Screens/liquidswipe_one.dart';
import 'package:quranic_words/Screens/scroll_caro.dart';
import 'package:quranic_words/data.dart';
import '../constants.dart';
import '../Widgets/hive_listener_builder.dart';

class LevelThree extends StatelessWidget {
  const LevelThree({super.key});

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
                          ),
                        ),
                        Text(
                          'Level 3',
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
                          'assets/img/orange.png',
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
                          final rawData = box.get('level_3');

                          if (rawData == null) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          final levelData = Map<String, List>.from(rawData as Map);

                          // Map category keys to threeTopics order
                          final categoryKeys = [
                            'patterns',
                            'past_tense',
                            'present_future',
                            'verb_patterns',
                            'misal',
                            'ajwaf',
                            'active_passive',
                            'active_passive',
                            'active_passive',
                            'active_passive',
                          ];

                          return ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: threeTopics.length,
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
                                        urduheading: threeTopics[i].topic,
                                        englishheading: threeTopics[i].eng,
                                        names: categoryData,
                                      )
                                          : ScrollList(
                                        urduheading: threeTopics[i].topic,
                                        englishheading: threeTopics[i].eng,
                                        file: categoryData,
                                        c: orange,
                                        level: '3',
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
                                          color: threeTopics[i].color,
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
                                              threeTopics[i].topic,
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
                                              threeTopics[i].eng,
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