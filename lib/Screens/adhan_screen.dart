import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/Settings/translation_lang.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart'; // Make sure you have `white`, `black`, etc. here

class AdhanScreen extends StatefulWidget {
  final Map<String, dynamic> data;

  const AdhanScreen({super.key, required this.data});

  @override
  State<AdhanScreen> createState() => _AdhanScreenState();
}

class _AdhanScreenState extends State<AdhanScreen> {
  String? language;

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  Future<void> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    language = prefs.getString('qasrulMuslimtrans');

    language == '' || language == null
        ? await prefs.setString("qasrulMuslimtrans", 'Urdu')
        : await prefs.setString("qasrulMuslimtrans", language!);

    setState(() {
      language = prefs.getString('qasrulMuslimtrans');
    });
  }

  Map<String, dynamic> toMap(dynamic val) {
    if (val is Map) return Map<String, dynamic>.from(val);
    return {};
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final Color themeColor = const Color(0xFF8BC34A);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adhan'),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Change Translation Language',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Language()),
              ).then((_) => getUserData());
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFDCEDC8), // light lime green
              Color(0xFFA5D6A7), // soft mint green
              // Color(0xFF80CBC4), // hint of teal for depth
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(12),
          children: [
            _buildAdhanSection('اذان', toMap(data['full_adhan']), themeColor),
            _buildAdhanSection('فجر کی اذان', toMap(data['fajar_adhan']), themeColor),
            _buildAdhanSection('اذان کا جواب', toMap(data['adhan_response']), themeColor),
            _buildAdhanSection('اذان کے بعد کی دعا', toMap(data['duas_after_adhan']), themeColor),
            _buildAdhanSection('اذان اور اقامت کے درمیان کی دعا', toMap(data['dua_between_adhan_and_aqamat']), themeColor),
            _buildAdhanSection('مسجد کی طرف جانے کی دعا', toMap(data['dua_when_going_to_mosque']), themeColor),
            _buildAdhanSection('مسجد میں داخل ہونے کی دعا', toMap(data['dua_when_entering_mosque']), themeColor),
            _buildAdhanSection('مسجد سے نکلنے کی دعا', toMap(data['dua_when_leaving_mosque']), themeColor),
          ],
        ),
      ),

    );
  }

  Widget _buildAdhanSection(String title, Map<String, dynamic> section, Color color) {
    final urdu = section['urdu'] ?? section['translation']?['urdu'];
    final english = section['english'] ?? section['translation']?['english'];
    final arabic = section['arabic'];
    final reference = section['reference'];
    final explanation = section['explanation_urdu'];

    return Card(
      color: white,

      clipBehavior: Clip.antiAliasWithSaveLayer,
      elevation: 4,
      shadowColor: Colors.grey.withOpacity(0.5),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: white,
          border: Border(
            right: BorderSide(width: 6.0, color: color),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (title.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              if (explanation != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: Text(
                    explanation,
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 16, color: Colors.brown),
                  ),
                ),
              if (arabic != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    arabic,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Noor e Hina',
                    ),
                  ),
                ),
              const Divider(),
              if (language == 'Urdu' && urdu != null)
                Text(
                  urdu,
                  textAlign: TextAlign.right,
                  style: TextStyle(fontSize: 20, color: black),
                ),
              if (language == 'English' && english != null)
                Text(
                  english,
                  textAlign: TextAlign.left,
                  style: TextStyle(fontSize: 20, color: black),
                ),
              if (reference != null) ...[
                const SizedBox(height: 10),
                Text(
                  '📖 $reference',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
