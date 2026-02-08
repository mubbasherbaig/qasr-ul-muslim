import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/Settings/translation_lang.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';

class AdhanDetailScreen extends StatefulWidget {
  final Map<String, dynamic> sectionData;
  final String titleEnglish;
  final String titleUrdu;

  const AdhanDetailScreen({
    Key? key,
    required this.sectionData,
    required this.titleEnglish,
    required this.titleUrdu,
  }) : super(key: key);

  @override
  State<AdhanDetailScreen> createState() => _AdhanDetailScreenState();
}

class _AdhanDetailScreenState extends State<AdhanDetailScreen> {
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

  @override
  Widget build(BuildContext context) {
    final Color themeColor = const Color(0xFF8BC34A);

    final urdu = widget.sectionData['urdu'] ?? widget.sectionData['translation']?['urdu'];
    final english = widget.sectionData['english'] ?? widget.sectionData['translation']?['english'];
    final arabic = widget.sectionData['arabic'];
    final referenceUrdu = widget.sectionData['reference_urdu'] ?? widget.sectionData['reference'];
    final referenceEnglish = widget.sectionData['reference_english'];
    final explanationUrdu = widget.sectionData['explanation_urdu'];
    final explanationEnglish = widget.sectionData['explanation_english'];

    final displayTitle = language == 'English' ? widget.titleEnglish : widget.titleUrdu;
    final displayReference = language == 'English' ? referenceEnglish : referenceUrdu;

    return Scaffold(
      appBar: AppBar(
        title: Text(displayTitle),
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
              Color(0xFFDCEDC8),
              Color(0xFFA5D6A7),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Card(
            color: white,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            elevation: 4,
            shadowColor: Colors.grey.withOpacity(0.5),
            child: Container(
              width: double.infinity,
              height: double.infinity,  // ← ADD THIS
              decoration: BoxDecoration(
                color: white,
                border: Border(
                  right: BorderSide(width: 6.0, color: themeColor),
                ),
              ),
              child: SingleChildScrollView(  // ← CHANGE THIS (was just Padding)
                padding: const EdgeInsets.all(16.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      if (language == 'Urdu' && explanationUrdu != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Text(
                            explanationUrdu,
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontSize: 16, color: Colors.brown),
                          ),
                        ),
                      if (language == 'English' && explanationEnglish != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10.0),
                          child: Text(
                            explanationEnglish,
                            textAlign: TextAlign.left,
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
                              color: themeColor,
                              fontWeight: FontWeight.w500,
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
                      if (displayReference != null && displayReference.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          '📖 $displayReference',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ]
                    ],
                  ),
                ),
              ),
            ),

        ),
      ),
    );
  }
}