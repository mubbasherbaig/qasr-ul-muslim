import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/Settings/translation_lang.dart';
import 'package:quranic_words/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SalahScreen extends StatefulWidget {
  final List<dynamic> steps;

  const SalahScreen({Key? key, required this.steps}) : super(key: key);

  @override
  State<SalahScreen> createState() => _SalahScreenState();
}

class _SalahScreenState extends State<SalahScreen> {
  String? language;

  static const _images = [
    'assets/img/salah_step2.png',
    'assets/img/salah_step3.png',
    'assets/img/salah_step3.png',
    'assets/img/salah_step4.png',
    'assets/img/salah_step4.png',
    'assets/img/salah_step1.png',
    'assets/img/salah_step5.png',
    'assets/img/salah_step5.png',
    'assets/img/salah_step6.png',
    'assets/img/salah_step6.png',
    'assets/img/salah_step6.png',
    'assets/img/salah_step6.png',
    'assets/img/salah_step6.png',
    'assets/img/salah_step7.png',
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
    final Color themeColor = const Color(0xFF26C6DA);

    return Scaffold(

      appBar: AppBar(
        title: const Text('Salah Steps'),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Change Translation Language',
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Language()),
              ).then((_) => getUserData());
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE0F7FA), // light cyan
              Color(0xFFB2EBF2), // slightly stronger cyan
              Color(0xFF81D4FA), // sky blue blend
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: widget.steps.length,
          separatorBuilder: (_, __) => const SizedBox(height: 20),
          itemBuilder: (context, i) {
            final grp = Map<String, dynamic>.from(widget.steps[i] as Map);
            final stepId = grp['step_id'] as int? ?? i + 1;
            final titleEn = grp['title_english'] ?? '';
            final titleUr = grp['title_urdu'] ?? '';
            final items = (grp['data'] as List)
                .map((e) => Map<String, dynamic>.from(e as Map))
                .toList();
            final img = (stepId - 1) < _images.length
                ? _images[stepId - 1]
                : 'assets/img/step_default.png';

            return _buildGroupCard(stepId, titleEn, titleUr, items, img, themeColor);
          },
        ),
      ),

    );
  }

  Widget _buildGroupCard(int id, String en, String ur,
      List<Map<String, dynamic>> items, String img, Color color) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      shadowColor: Colors.grey.withOpacity(0.4),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(width: 5, color: color),
          ),
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _badge('STEP $id'),
                _badge('Salah'),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(img, fit: BoxFit.cover),
            ),
            const SizedBox(height: 12),
            Text(
              en,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              ur,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            for (final item in items) ...[
              Text(
                item['arabic_text'] ?? '',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Noor e Hina',
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 10),
              if (language == 'Urdu')
                Text(
                  item['translation_urdu'] ?? '',
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black87,
                  ),
                ),
              if (language == 'English')
                Text(
                  item['translation_english'] ?? '',
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black87,
                  ),
                ),
              if ((item['reference'] ?? '').isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  '📖 ${item['reference']}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.blueGrey,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 14),
            ],

          ],
        ),
      ),
    );
  }

  Widget _badge(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: const Color(0xFFE0F7FA),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    ),
  );
}
