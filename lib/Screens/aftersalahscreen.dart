import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';
import 'Settings/floating_counter.dart';
import 'Settings/translation_lang.dart';

class AfterSalahScreen extends StatefulWidget {
  final List<dynamic> steps;
  final String titleEng;
  final String titleUrdu;

  const AfterSalahScreen({
    Key? key,
    required this.steps,
    required this.titleEng,
    required this.titleUrdu,
  }) : super(key: key);

  @override
  State<AfterSalahScreen> createState() => _AfterSalahScreenState();
}

class _AfterSalahScreenState extends State<AfterSalahScreen> {
  bool showUrdu = true;
  int currentPage = 0;
  Map<int, int> pageCounts = {};
  PageController? _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    getUserData();
    _loadCounts();
  }

  Future<void> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    language = prefs.getString('qasrulMuslimtrans') ?? 'Urdu';
    setState(() {});
  }

  Future<void> _loadCounts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    for (int i = 0; i < widget.steps.length; i++) {
      pageCounts[i] = prefs.getInt('after_salah_count_$i') ?? 0;
    }
    setState(() {});
  }

  Future<void> _saveCount(int page, int count) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('after_salah_count_$page', count);
  }

  void _onCountChanged(int page, int count) {
    setState(() {
      pageCounts[page] = count;
    });
    _saveCount(page, count);
  }

  @override
  Widget build(BuildContext context) {
    final azkarList = widget.steps.map((item) {
      return {
        'arabic': item['arabic_text'] ?? '',
        'urduText': item['translation_urdu'] ?? '',
        'englishText': item['translation_en'] ?? '',
        'reference': item['reference'] ?? '',
        'explanation': item['explanation'] ?? '',
        'repeats_urdu': item['repeats']?['urdu'] ?? '',
        'repeats_english': item['repeats']?['english'] ?? '',
      };
    }).toList();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFF3E0),
            Color(0xFFFFA726),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Column(
              children: [
                Text(
                  widget.titleEng,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  widget.titleUrdu,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black54,
                    fontFamily: 'NotoNastaliqUrdu',
                  ),
                ),
              ],
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFFFFCC80),
          foregroundColor: Colors.black,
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
        body: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: azkarList.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final az = azkarList[index];
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (az['explanation']!.isNotEmpty)
                                  Text(
                                    '${az['explanation']}',
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily: 'NotoNastaliqUrdu',
                                      color: Colors.brown,
                                    ),
                                  ),
                                const SizedBox(height: 12),
                                if (az['arabic']!.isNotEmpty)
                                  Text(
                                    az['arabic'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange,
                                      fontFamily: 'Noor e Hina',
                                    ),
                                  ),
                                const SizedBox(height: 12),

                                if (language == 'Urdu')
                                  Text(
                                    az['urduText'],
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontFamily: 'NotoNastaliqUrdu',
                                      color: Colors.black87,
                                    ),
                                  ),
                                if (language == 'English')
                                  Text(
                                    az['englishText'],
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                const SizedBox(height: 12),

                                if (showUrdu && az['repeats_urdu']!.isNotEmpty)
                                  Text(
                                    '${az['repeats_urdu']}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      color: Colors.teal,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                if (!showUrdu && az['repeats_english']!.isNotEmpty)
                                  Text(
                                    '${az['repeats_english']}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.teal,
                                    ),
                                  ),
                                const SizedBox(height: 12),

                                if (az['reference']!.isNotEmpty)
                                  Text(
                                    '${az['reference']}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Image.asset(
                        'assets/img/azkar_img.png',
                        height: 80,
                      ),
                    ],
                  ),
                );
              },
            ),

            // Floating Counter
            FloatingCounter(
              currentPage: currentPage,
              totalPages: azkarList.length,
              onCountChanged: _onCountChanged,
              pageCounts: pageCounts,
            ),
          ],
        ),
      ),
    );
  }
}