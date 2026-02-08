import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/Settings/translation_lang.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SalahStepDetailScreen extends StatefulWidget {
  final Map<String, dynamic> stepData;
  final int stepIndex;

  const SalahStepDetailScreen({
    Key? key,
    required this.stepData,
    required this.stepIndex,
  }) : super(key: key);

  @override
  State<SalahStepDetailScreen> createState() => _SalahStepDetailScreenState();
}

class _SalahStepDetailScreenState extends State<SalahStepDetailScreen> {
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
    final stepId = widget.stepData['step_id'] as int? ?? widget.stepIndex + 1;
    final titleEn = widget.stepData['title_english'] ?? '';
    final titleUr = widget.stepData['title_urdu'] ?? '';
    final items = (widget.stepData['data'] as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
    final img = widget.stepIndex < _images.length
        ? _images[widget.stepIndex]
        : 'assets/img/step_default.png';

    return Scaffold(
      appBar: AppBar(
        title: Text(language == 'English' ? titleEn : titleUr),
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
              Color(0xFFE0F7FA),
              Color(0xFFB2EBF2),
              Color(0xFF81D4FA),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              clipBehavior: Clip.antiAlias,
              shadowColor: Colors.grey.withOpacity(0.4),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(width: 5, color: themeColor),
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
                        _badge('STEP $stepId'),
                        _badge('Salah'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(img, fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 12),
                    // Show only selected language title
                    if (language == 'English')
                      Text(
                        titleEn,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    if (language == 'Urdu')
                      Text(
                        titleUr,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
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
                      // Language-specific explanation display
                      if (language == 'Urdu' && (item['explanation_urdu'] ?? item['explanation'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          item['explanation_urdu'] ?? item['explanation'] ?? '',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.brown,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                      if (language == 'English' && (item['explanation_english'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          item['explanation_english'] ?? '',
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.brown,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                      // Language-specific reference display
                      if (language == 'Urdu' && (item['reference_urdu'] ?? item['reference'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          '📖 ${item['reference_urdu'] ?? item['reference']}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.blueGrey,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      if (language == 'English' && (item['reference_english'] ?? '').isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          '📖 ${item['reference_english']}',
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
            ),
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