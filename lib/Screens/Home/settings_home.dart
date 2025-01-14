import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/Settings/listtype_setting.dart';
import 'package:quranic_words/Screens/Settings/settings.dart';
import 'package:quranic_words/Screens/Settings/translation_lang.dart';
import 'package:quranic_words/constants.dart';

class SettingsHomeScreen extends StatefulWidget {
  const SettingsHomeScreen({super.key});

  @override
  State<SettingsHomeScreen> createState() => _SettingsHomeScreenState();
}

class _SettingsHomeScreenState extends State<SettingsHomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: const AssetImage('assets/img/circles.png'),
                    opacity: 0.3,
                    fit: BoxFit.cover)),
            height: size.height * 0.2,
            child: Center(
                child: sgender == 'Girl'
                    ? Image.asset('assets/img/girl.png')
                    : Image.asset('assets/img/boy.png')),
          ),
          Text(
            sname!,
            style: TextStyle(
                fontSize: size.width * 0.06, fontWeight: FontWeight.w700),
          ),
          SizedBox(
            height: size.height * 0.45,
            child: ListView(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SettingsScreen()));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border:
                            Border.all(width: 1, color: red.withOpacity(0.7))),
                    child: ListTile(
                      leading: Icon(
                        Icons.person_2_rounded,
                        color: red,
                      ),
                      title: Text('Change Name'),
                      tileColor: red.withOpacity(0.08),
                      trailing: Icon(Icons.arrow_forward_ios_rounded),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ListType()));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                            width: 1, color: torquise.withOpacity(0.7))),
                    child: ListTile(
                      leading: Icon(Icons.list, color: torquise),
                      title: Text('Change List Style'),
                      tileColor: torquise.withOpacity(0.08),
                      trailing: Icon(Icons.arrow_forward_ios_rounded),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Language()));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                            width: 1, color: listpink.withOpacity(0.7))),
                    child: ListTile(
                      leading: Icon(
                        Icons.g_translate_outlined,
                        color: listpink,
                      ),
                      tileColor: listpink.withOpacity(0.08),
                      title: Text('Change Translation Language'),
                      trailing: Icon(Icons.arrow_forward_ios_rounded),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
