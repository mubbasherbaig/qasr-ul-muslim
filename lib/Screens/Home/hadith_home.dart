import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Models/hadith_data.dart';
import '../hadith_screen.dart'; // detail screen for hadiths

class HadithHomeScreen extends StatefulWidget {
  const HadithHomeScreen({Key? key}) : super(key: key);

  @override
  State<HadithHomeScreen> createState() => _HadithHomeScreenState();
}

class _HadithHomeScreenState extends State<HadithHomeScreen> {
  final CollectionReference _collectionRef =
  FirebaseFirestore.instance.collection('hadees_data');
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // In this screen, we only initialize the repository if it hasn't been done already.
    // (Data is prefetched in the TimeHomeScreen or splash screen.)
    // HadithRepository.initializeHive().then((_) {
    //   // Listen for Firestore updates to refresh the cache.
    //   HadithRepository.listenForFirestoreUpdates();
    //   // For a quick UI update, we simply mark loading complete.
    //   setState(() {
    //     _isLoading = false;
    //   });
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: StreamBuilder<QuerySnapshot>(
        stream: _collectionRef.orderBy('surah_id').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Error loading data',
                style: TextStyle(color: Colors.white),
              ),
            );
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }
          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(
              child: Text(
                'No surahs found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemCount: docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final doc = docs[index];
              final surahId = doc['surah_id'] ?? 0;
              final surahNameArabic =
                  doc['surah_name_arabic'] ?? 'No Arabic Name';
              final surahNameEnglish =
                  doc['surah_name_english'] ?? 'No English Name';

              return _buildSurahTile(
                surahId: surahId,
                surahNameArabic: surahNameArabic,
                surahNameEnglish: surahNameEnglish,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSurahTile({
    required int surahId,
    required String surahNameArabic,
    required String surahNameEnglish,
  }) {
    return GestureDetector(
      onTap: () {
        // Navigate to the detail screen.
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SurahHadithsScreen(
              surahId: surahId,
              surahNameArabic: surahNameArabic,
              surahNameEnglish: surahNameEnglish,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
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
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: const Color.fromARGB(255, 21, 114, 108),
              child: Text(
                '$surahId',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    surahNameArabic,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Noor e Hina',
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    surahNameEnglish,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}
