import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import '../Widgets/hive_listener_builder.dart';
import 'adhan_screen.dart';

class AdhanListScreen extends StatefulWidget {
  const AdhanListScreen({Key? key}) : super(key: key);

  @override
  State<AdhanListScreen> createState() => _AdhanListScreenState();
}

class _AdhanListScreenState extends State<AdhanListScreen> {
  String? language;

  // Define the order and display info for each section
  final List<Map<String, String>> sections = [
    {
      'key': 'full_adhan',
      'titleEnglish': 'Adhan',
      'titleUrdu': 'اذان',
    },
    {
      'key': 'fajar_adhan',
      'titleEnglish': 'Fajr Adhan',
      'titleUrdu': 'فجر کی اذان',
    },
    {
      'key': 'adhan_response',
      'titleEnglish': 'Response to Adhan',
      'titleUrdu': 'اذان کا جواب',
    },
    {
      'key': 'duas_after_adhan',
      'titleEnglish': 'Dua After Adhan',
      'titleUrdu': 'اذان کے بعد کی دعا',
    },
    {
      'key': 'dua_between_adhan_and_aqamat',
      'titleEnglish': 'Dua Between Adhan and Iqamah',
      'titleUrdu': 'اذان اور اقامت کے درمیان کی دعا',
    },
    {
      'key': 'dua_when_going_to_mosque',
      'titleEnglish': 'Dua When Going to Mosque',
      'titleUrdu': 'مسجد کی طرف جانے کی دعا',
    },
    {
      'key': 'dua_when_entering_mosque',
      'titleEnglish': 'Dua When Entering Mosque',
      'titleUrdu': 'مسجد میں داخل ہونے کی دعا',
    },
    {
      'key': 'dua_when_leaving_mosque',
      'titleEnglish': 'Dua When Leaving Mosque',
      'titleUrdu': 'مسجد سے نکلنے کی دعا',
    },
  ];

  @override
  void initState() {
    super.initState();
    getUserData();
  }

  Future<void> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    language = prefs.getString('qasrulMuslimtrans') ?? 'Urdu';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final Color themeColor = const Color(0xFF8BC34A);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == 'English' ? 'Adhan & Related Duas' : 'اذان اور متعلقہ دعائیں'),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: HiveListenerBuilderUntyped(
        boxName: 'salah_azkar',
        builder: (context, box) {
          final rawData = box.get('adhan');

          if (rawData == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = Map<String, dynamic>.from(rawData as Map);

          return Container(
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
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sections.length,
              itemBuilder: (context, index) {
                final section = sections[index];
                final sectionKey = section['key']!;
                final titleEn = section['titleEnglish']!;
                final titleUr = section['titleUrdu']!;

                // Get the actual data for this section
                final sectionData = data[sectionKey] != null
                    ? Map<String, dynamic>.from(data[sectionKey] as Map)
                    : null;

                // Skip if section doesn't exist in database
                if (sectionData == null) return const SizedBox.shrink();

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AdhanDetailScreen(
                            sectionData: sectionData,
                            titleEnglish: titleEn,
                            titleUrdu: titleUr,
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border(
                          left: BorderSide(width: 6, color: themeColor),
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Icon
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: themeColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Titles - BOTH languages
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // English title
                                Text(
                                  titleEn,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                // Urdu title
                                Text(
                                  titleUr,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                              ],
                            ),
                          ),

                          // Arrow icon
                          Icon(
                            language == 'English'
                                ? Icons.arrow_forward_ios
                                : Icons.arrow_back_ios,
                            color: themeColor,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}