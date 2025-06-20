import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../Widgets/home_boxes.dart';
import 'adhan_screen.dart';
import 'salah_screen.dart';
import 'after_salah_category_screen.dart';

class SalahAzkarCategoriesScreen extends StatefulWidget {
  const SalahAzkarCategoriesScreen({super.key});

  @override
  State<SalahAzkarCategoriesScreen> createState() => _SalahAzkarCategoriesScreenState();
}

class _SalahAzkarCategoriesScreenState extends State<SalahAzkarCategoriesScreen> {
  @override
  void initState() {
    super.initState();
    _initHive();
  }

  Future<void> _initHive() async {
    await Hive.initFlutter();
    await Hive.openBox('salah_azkar');
  }

  Future<Map<String, dynamic>> _fetchDoc(String docId) async {
    final box = Hive.box('salah_azkar');
    if (box.containsKey(docId)) {
      return Map<String, dynamic>.from(box.get(docId));
    }
    final snap = await FirebaseFirestore.instance
        .collection('salah_azkar')
        .doc(docId)
        .get();
    final data = snap.data() ?? <String, dynamic>{};
    box.put(docId, data);
    return data;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Salah Azkar"),
        backgroundColor: const Color(0xFF26C6DA),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ─── Adhan ───────────────────────────
            InkWell(
              onTap: () async {
                final doc = await _fetchDoc('adhan');
                if (doc.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AdhanScreen(data: doc), // You'll create this
                    ),
                  );
                } else {
                  debugPrint("❌ No data for adhan");
                }
              },
              child: HomeBoxes(
                size: size,
                img: 'assets/img/adhan.png', // Add this image in your assets
                engText: 'Adhan',
                urduText: 'اذان',
                color1: const Color(0xFFF1F8E9),
                color2: const Color(0xFF8BC34A),
                shadow: const Color(0xFFC5E1A5),
              ),
            ),
            const SizedBox(height: 16),

            // ─── Salah ───────────────────────────
            InkWell(
              onTap: () async {
                final doc = await _fetchDoc('salah');
                final steps = (doc['data'] as List<dynamic>?) ?? [];
                if (steps.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SalahScreen(steps: steps),
                    ),
                  );
                } else {
                  debugPrint("❌ No data for salah");
                }
              },
              child: HomeBoxes(
                size: size,
                img: 'assets/img/namaz.png',
                engText: 'Salah',
                urduText: 'نماز کے اندر',
                color1: const Color(0xFFE0F7FA),
                color2: const Color(0xFF26C6DA),
                shadow: const Color(0xFFB2EBF2),
              ),
            ),

            const SizedBox(height: 16),

            // ─── After Salah ───────────────────────────
            InkWell(
              onTap: () async {
                final doc = await _fetchDoc('after_salah');
                final rawCats = doc['categories'] as Map?;
                final cats = rawCats
                    ?.map((k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v)));
                if (cats != null && cats.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AfterSalahCategoryScreen(categories: cats),
                    ),
                  );
                } else {
                  debugPrint("❌ No categories in after_salah");
                }
              },
              child: HomeBoxes(
                size: size,
                img: 'assets/img/azkar_img.png',
                engText: 'After Salah',
                urduText: 'نماز کے بعد',
                color1: const Color(0xFFFFF3E0),
                color2: const Color(0xFFFFA726),
                shadow: const Color(0xFFFFE0B2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
