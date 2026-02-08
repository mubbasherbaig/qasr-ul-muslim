import 'package:flutter/material.dart';
import 'package:quranic_words/hive_data/hadith_data.dart';
import '../Widgets/hive_listener_builder.dart';
import '../Widgets/qaida.dart';

class SurahHadithsScreen extends StatelessWidget {
  final int surahId;
  final String surahNameArabic;
  final String surahNameEnglish;

  const SurahHadithsScreen({
    Key? key,
    required this.surahId,
    required this.surahNameArabic,
    required this.surahNameEnglish,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 190, 232, 229),
            Color.fromARGB(255, 21, 114, 108),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Column(
            children: [
              Text(
                surahNameArabic,
                style: const TextStyle(
                  color: Colors.teal,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Noor e Hina',
                ),
              ),
              Text(
                surahNameEnglish,
                style: const TextStyle(
                  color: Colors.teal,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          centerTitle: true,
        ),
        body: HiveListenerBuilderUntyped(
          boxName: 'hadith_surah_data',
          builder: (context, box) {
            final key = surahId.toString();
            final rawData = box.get(key);

            if (rawData == null) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            List<Hadith> hadiths;
            if (rawData is List) {
              hadiths = rawData.cast<Hadith>();
            } else {
              return const Center(
                child: Text(
                  'Invalid data format',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            if (hadiths.isEmpty) {
              return const Center(
                child: Text(
                  'No hadiths found for this surah',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Column(
                      children: hadiths.map((hadith) {
                        return _buildHadithCard(
                          hadithNumber: hadith.reference,
                          textArabic: hadith.arabicText,
                          textUrdu: hadith.urduTranslation,
                          book: hadith.title,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.menu_book),
                    label: Text("Read Full $surahNameEnglish"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 21, 114, 108),
                      foregroundColor: const Color.fromARGB(255, 147, 254, 197),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => _goToQuranPage(context),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHadithCard({
    required String book,
    required String hadithNumber,
    required String textArabic,
    required String textUrdu,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textArabic,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Noor e Hina',
                    height: 1.4,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  textUrdu,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    fontFamily: 'NotoNastaliqUrdu',
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.menu_book, color: Colors.teal, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$book (#$hadithNumber)',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _goToQuranPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Qaida(
          title: 'Quran (15 lines)',
          path: 'assets/file/quran-kingfahad_compressed.pdf',
          initialPage: 6,
        ),
      ),
    );
    debugPrint("Navigating user to Quran page for Surah ID: $surahId");
  }
}