import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/salah_steps_list.dart';
import '../Widgets/home_boxes.dart';
import 'adhan_list_screen.dart';
import 'adhan_screen.dart';
import 'salah_screen.dart';
import 'after_salah_category_screen.dart';

class SalahAzkarCategoriesScreen extends StatelessWidget {
  const SalahAzkarCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Salah Azkar"),
        backgroundColor: const Color(0xFF26C6DA),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Adhan
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdhanListScreen()),
                );
              },
              child: HomeBoxes(
                size: size,
                img: 'assets/img/adhan.png',
                engText: 'Adhan',
                urduText: 'اذان',
                color1: const Color(0xFFF1F8E9),
                color2: const Color(0xFF8BC34A),
                shadow: const Color(0xFFC5E1A5),
              ),
            ),
            const SizedBox(height: 16),

            // Salah
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SalahStepsListScreen()),
                );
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

            // After Salah
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AfterSalahCategoryScreen()),
                );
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