import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

import '../Widgets/qaida.dart';
import 'package:quranic_words/hive_data/hadith_data.dart';

class SurahHadithsScreen extends StatefulWidget {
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
  _SurahHadithsScreenState createState() => _SurahHadithsScreenState();
}

class _SurahHadithsScreenState extends State<SurahHadithsScreen> {
  late Future<List<Hadith>> _hadithDataFuture;

  @override
  void initState() {
    super.initState();
    _hadithDataFuture = getHadithData();
  }

  Future<List<Hadith>> getHadithData() async {
    try {
      // Use the dedicated box for surah hadith data.
      final box = Hive.box('hadith_surah_data');
      final key = widget.surahId.toString();

      print("Fetching Hadiths for Surah ID: $key");

      // Check if data exists in Hive.
      if (box.containsKey(key)) {
        final rawData = box.get(key);
        print("🔥 Hive Data for Surah ID $key: $rawData");
        if (rawData is List) {
          final hadithList = rawData.cast<Hadith>();
          debugPrint("✅ Hadiths loaded from Hive for Surah ID: $key");
          return hadithList;
        } else {
          print("⚠️ Unexpected Hive data format! Clearing and refetching.");
          await box.delete(key);
        }
      }

      // Fetch from Firestore if not found in Hive.
      final doc = await FirebaseFirestore.instance
          .collection('hadees_data') // Ensure this matches your Firestore collection
          .doc(key)
          .get();

      if (doc.exists && doc.data() != null) {
        final docData = doc.data() as Map<String, dynamic>;
        print("🔥 Firestore Document Data for Surah ID $key: $docData");

        if (!docData.containsKey("hadiths")) {
          print("❌ 'hadiths' field not found in Firestore document!");
          return [];
        }

        // Convert the list of raw maps to List<Hadith>
        List<dynamic> rawHadithList = docData['hadiths'];
        List<Hadith> hadithObjects = rawHadithList.map((item) {
          return Hadith.fromMap(item as Map<String, dynamic>);
        }).toList();

        // (Optional) Sort the hadiths if necessary.
        // hadithObjects.sort((a, b) => a.reference.compareTo(b.reference));

        // Save the list to Hive for offline use.
        await box.put(key, hadithObjects);
        debugPrint("✅ Hadiths fetched from Firestore and saved to Hive.");
        return hadithObjects;
      } else {
        print("❌ No Hadiths found in Firestore for Surah ID: $key");
        return [];
      }
    } catch (e) {
      debugPrint("❌ Exception in getHadithData: $e");
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Gradient background.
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
        // AppBar with surah names.
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Column(
            children: [
              Text(
                widget.surahNameArabic,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                widget.surahNameEnglish,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          centerTitle: true,
        ),
        // FutureBuilder that waits for the hadith data.
        body: FutureBuilder<List<Hadith>>(
          future: _hadithDataFuture,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(
                child: Text(
                  'Error loading hadiths',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  'No data found for this surah',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final List<Hadith> hadiths = snapshot.data!;
            return Column(
              children: [
                // Scrollable list of hadith cards.
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Column(
                      children: hadiths.map((hadith) {
                        // Map Hadith object fields to your UI.
                        return _buildHadithCard(
                          // You can adjust the mapping as needed.
                          // For example, use 'reference' for hadithNumber, 'arabicText' for textArabic, etc.
                          hadithNumber: hadith.reference,
                          textArabic: hadith.arabicText,
                          textUrdu: hadith.urduTranslation,
                          book: hadith.title,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                // Button to navigate to the Quran page.
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.menu_book),
                    label: Text("Read Full ${widget.surahNameEnglish}"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 21, 114, 108),
                      foregroundColor: const Color.fromARGB(255, 147, 254, 197),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _goToQuranPage,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Builds a card for each hadith.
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
          onTap: () {
            // Optional: add tap functionality if needed.
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Arabic text.
                Text(
                  textArabic,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                // Urdu text.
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
                // Display book name and hadith number.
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

  /// Navigates the user to the Quran page.
  void _goToQuranPage() {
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
    debugPrint("Navigating user to Quran page for Surah ID: ${widget.surahId}");
  }
}
