import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/level_one.dart';
import 'package:quranic_words/Screens/level_three.dart';
import 'package:quranic_words/Screens/level_two.dart';
import 'package:quranic_words/Screens/Settings/listtype_setting.dart';

import '../constants.dart';

class LevelsScreen extends StatefulWidget {
  const LevelsScreen({super.key});

  @override
  State<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends State<LevelsScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
        backgroundColor: torquise,
        body: Column(
          children: [
            Container(
              width: size.width,
              color: torquise,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(8, 20, 8, 0),
                    height: size.height * 0.13,
                    width: size.width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: white,
                                )),
                            Text('Levels',
                                style: TextStyle(
                                    color: white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: size.width * 0.055)),
                          ],
                        ),
                        IconButton(
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const ListType()),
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
                            )),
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
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Choose Level',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: size.width * 0.05),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: size.width * 0.3,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const LevelOne()),
                              );
                            },
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Image.asset(
                                  'assets/img/lvl1.png',
                                  // color: red,
                                ),
                                // Text(
                                //   'Level 1',
                                //   style: TextStyle(
                                //       color: white,
                                //       fontWeight: FontWeight.w700,
                                //       fontSize: size.width * 0.05),
                                // ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 50,
                        ),
                        SizedBox(
                          height: size.width * 0.3,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const LevelTwo()),
                              );
                            },
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Image.asset(
                                  'assets/img/lvl2.png',
                                  // color: yellow,
                                ),
                                // Text(
                                //   'Level 2',
                                //   style: TextStyle(
                                //       color: black,
                                //       fontWeight: FontWeight.w700,
                                //       fontSize: size.width * 0.05),
                                // ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      height: size.width * 0.3,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const LevelThree()),
                          );
                        },
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/img/lvl3.png',
                              // color: orange,
                            ),
                            // Text(
                            //   'Level 3',
                            //   style: TextStyle(
                            //       color: black,
                            //       fontWeight: FontWeight.w700,
                            //       fontSize: size.width * 0.05),
                            // ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Image.asset(
                        'assets/img/levels.png',
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ));
  }
}
