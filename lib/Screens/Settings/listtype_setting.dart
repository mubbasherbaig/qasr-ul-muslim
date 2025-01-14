import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants.dart';

class ListType extends StatefulWidget {
  const ListType({super.key});

  @override
  State<ListType> createState() => _ListTypeState();
}

class _ListTypeState extends State<ListType> {
  String? list = liststyle;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quranic Words Style'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(
              height: size.height * 0.05,
            ),
            SizedBox(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'View Style: $list',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ListTile(
                      leading: Radio<String>(
                        value: 'Swipe',
                        groupValue: list,
                        onChanged: (value) async {
                          setState(() {
                            list = value!;
                          });
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();

                          prefs.setString('qasrulMuslimlist', list!);
                          setState(() {
                            liststyle = prefs.getString('qasrulMuslimlist');
                          });
                        },
                      ),
                      title: InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            setState(() {
                              list = 'Swipe';
                            });
                            SharedPreferences prefs =
                                await SharedPreferences.getInstance();

                            prefs.setString('qasrulMuslimlist', list!);
                            setState(() {
                              liststyle = prefs.getString('qasrulMuslimlist');
                            });
                          },
                          child: const Text('Swipe')),
                    ),
                    ListTile(
                      leading: Radio<String>(
                        value: 'List',
                        groupValue: list,
                        onChanged: (value) async {
                          setState(() {
                            list = value!;
                          });
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();

                          prefs.setString('qasrulMuslimlist', list!);
                          setState(() {
                            liststyle = prefs.getString('qasrulMuslimlist');
                          });
                        },
                      ),
                      title: InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            setState(() {
                              list = 'List';
                            });
                            SharedPreferences prefs =
                                await SharedPreferences.getInstance();

                            prefs.setString('qasrulMuslimlist', list!);
                            setState(() {
                              liststyle = prefs.getString('qasrulMuslimlist');
                            });
                          },
                          child: const Text('List')),
                    ),
                    const SizedBox(
                      height: 30,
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
