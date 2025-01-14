import 'package:flutter/material.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  TextEditingController name = TextEditingController();
  String selectedGender = sgender!;
  String error = '';
  String uname = sname!;

  @override
  void initState() {
    setState(() {
      name.value = TextEditingValue(
        text: sname!,
        selection: TextSelection.fromPosition(
          TextPosition(offset: sname!.split(' ').first.length),
        ),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Who You Are?'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(
                height: size.height * 0.05,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/img/boy.png', width: 150),
                  Image.asset('assets/img/girl.png', width: 150),
                ],
              ),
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
                        'Your Gender: $selectedGender',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      ListTile(
                        leading: Radio<String>(
                          value: 'Boy',
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                              name = name;
                            });
                          },
                        ),
                        title: InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              setState(() {
                                selectedGender = 'Boy';
                                name = name;
                              });
                            },
                            child: const Text('Boy')),
                      ),
                      ListTile(
                        leading: Radio<String>(
                          value: 'Girl',
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                              name = name;
                            });
                          },
                        ),
                        title: InkWell(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () {
                              setState(() {
                                selectedGender = 'Girl';
                                name = name;
                              });
                            },
                            child: const Text('Girl')),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Text(
                        'Enter Your Good Name:    $uname',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextField(
                        controller: name,
                        decoration: const InputDecoration(
                          hintText: 'Your Name Here',
                          enabledBorder: UnderlineInputBorder(),
                          focusedBorder: UnderlineInputBorder(),
                          border: UnderlineInputBorder(),
                        ),
                        onSubmitted: (value) {
                          setState(() {
                            uname = value;
                          });
                        },
                        onChanged: (value) {},
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      SizedBox(
                          width: size.width,
                          child: ElevatedButton(
                              onPressed: () async {
                                if (name.text.trim().isNotEmpty) {
                                  SharedPreferences prefs =
                                      await SharedPreferences.getInstance();
                                  prefs.setString(
                                      'qasrulMuslimname', name.text);
                                  prefs.setString(
                                      'qasrulMuslimgender', selectedGender);

                                  setState(() {
                                    error = '';
                                    sname = name.text;
                                    sgender = selectedGender;
                                  });
                                  // ignore: use_build_context_synchronously
                                  Navigator.pop(context, '$sname,$sgender');
                                } else {
                                  setState(() {
                                    error = 'Enter Your Name';
                                  });
                                }
                              },
                              child: const Text('Save'))),
                      SizedBox(
                        width: size.width,
                        child: Center(
                          child: Text(
                            error,
                            style: TextStyle(
                                color: red,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
              const Text('Visit our Website',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              InkWell(
                  onTap: () =>
                      launchUrl(Uri.parse('https://qasrulmuslim.com/home/')),
                  child: const Text('qasrulmuslim.com',
                      style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Colors.blue))),
            ],
          ),
        ),
      ),
    );
  }
}
