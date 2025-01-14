import 'package:flutter/material.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  String? lang = language;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Word by Word 30 Para'),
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
                      'Language: $lang',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ListTile(
                      leading: Radio<String>(
                        value: 'Urdu',
                        groupValue: lang,
                        onChanged: (value) async {
                          setState(() {
                            lang = value!;
                          });
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();

                          prefs.setString('qasrulMuslimtrans', lang!);
                          setState(() {
                            language = prefs.getString('qasrulMuslimtrans');
                          });
                        },
                      ),
                      title: InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            setState(() {
                              lang = 'Urdu';
                            });
                            SharedPreferences prefs =
                                await SharedPreferences.getInstance();

                            prefs.setString('qasrulMuslimtrans', lang!);
                            setState(() {
                              language = prefs.getString('qasrulMuslimtrans');
                            });
                          },
                          child: const Text('Urdu')),
                    ),
                    ListTile(
                      leading: Radio<String>(
                        value: 'English',
                        groupValue: lang,
                        onChanged: (value) async {
                          setState(() {
                            lang = value!;
                          });
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();

                          prefs.setString('qasrulMuslimtrans', lang!);
                          setState(() {
                            language = prefs.getString('qasrulMuslimtrans');
                          });
                        },
                      ),
                      title: InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            setState(() {
                              lang = 'English';
                            });
                            SharedPreferences prefs =
                                await SharedPreferences.getInstance();

                            prefs.setString('qasrulMuslimtrans', lang!);
                            setState(() {
                              language = prefs.getString('qasrulMuslimtrans');
                            });
                          },
                          child: const Text('English')),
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
