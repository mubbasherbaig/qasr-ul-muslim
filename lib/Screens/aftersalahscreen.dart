import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Widgets/hive_listener_builder.dart';
import '../constants.dart';
import 'Settings/floating_counter.dart';
import 'Settings/translation_lang.dart';
import 'Settings/staticconter.dart';

class AfterSalahScreen extends StatefulWidget {
  final String categoryKey;
  final String titleEng;
  final String titleUrdu;

  const AfterSalahScreen({
    Key? key,
    required this.categoryKey,
    required this.titleEng,
    required this.titleUrdu,
  }) : super(key: key);

  @override
  State<AfterSalahScreen> createState() => _AfterSalahScreenState();
}

class _AfterSalahScreenState extends State<AfterSalahScreen> {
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
    final key = 'after_salah_${widget.categoryKey}';
    setState(() {});
  }

  Future<void> _saveCount(int page, int count) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final key = 'after_salah_${widget.categoryKey}_$page';
    await prefs.setInt(key, count);
  }

  void _onCountChanged(int page, int count) {
    setState(() {
      pageCounts[page] = count;
    });
    _saveCount(page, count);
  }

  @override
  Widget build(BuildContext context) {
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
          title: Text(
            language == 'English' ? widget.titleEng : widget.titleUrdu,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.black,
              fontWeight: FontWeight.bold,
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
        body: HiveListenerBuilderUntyped(
          boxName: 'salah_azkar',
          builder: (context, box) {
            final rawData = box.get('after_salah');

            if (rawData == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final data = Map<String, dynamic>.from(rawData as Map);
            final categories = data['categories'] as Map?;

            if (categories == null || !categories.containsKey(widget.categoryKey)) {
              return const Center(child: Text('Category not found'));
            }

            final categoryData = Map<String, dynamic>.from(categories[widget.categoryKey] as Map);
            final steps = (categoryData['data'] as List?) ?? [];

            if (steps.isEmpty) {
              return const Center(child: Text('No azkar found'));
            }

            final azkarList = steps.map((item) {
              return {
                'arabic': item['arabic_text'] ?? '',
                'translation_urdu': item['translation_urdu'] ?? '',
                'translation_english': item['translation_en'] ?? '',
                'explanation_urdu': item['explanation_urdu'] ?? '',
                'explanation_english': item['explanation_english'] ?? '',
                'reference_urdu': item['reference_urdu'] ?? '',
                'reference_english': item['reference_english'] ?? '',
                'repeats_urdu': item['repeats']?['urdu'] ?? '',
                'repeats_english': item['repeats']?['english'] ?? '',
              };
            }).toList();

            return Stack(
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
                                    // Explanation - Language specific
                                    if (language == 'Urdu' && az['explanation_urdu']!.isNotEmpty)
                                      Text(
                                        az['explanation_urdu'],
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontFamily: 'NotoNastaliqUrdu',
                                          color: Colors.brown,
                                        ),
                                      ),
                                    if (language == 'English' && az['explanation_english']!.isNotEmpty)
                                      Text(
                                        az['explanation_english'],
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.brown,
                                        ),
                                      ),
                                    if ((language == 'Urdu' && az['explanation_urdu']!.isNotEmpty) ||
                                        (language == 'English' && az['explanation_english']!.isNotEmpty))
                                      const SizedBox(height: 12),

                                    // Arabic Text
                                    if (az['arabic']!.isNotEmpty)
                                      Text(
                                        az['arabic'],
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Noor e Hina',
                                          color: Colors.orange,
                                        ),
                                      ),
                                    const SizedBox(height: 12),

                                    // Translation - Language specific
                                    if (language == 'Urdu')
                                      Text(
                                        az['translation_urdu'],
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontFamily: 'NotoNastaliqUrdu',
                                          color: Colors.black87,
                                        ),
                                      ),
                                    if (language == 'English')
                                      Text(
                                        az['translation_english'],
                                        textAlign: TextAlign.left,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontStyle: FontStyle.italic,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    const SizedBox(height: 12),

                                    // Repeats - Language specific
                                    if (language == 'Urdu' && az['repeats_urdu']!.isNotEmpty)
                                      Text(
                                        az['repeats_urdu'],
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontFamily: 'NotoNastaliqUrdu',
                                          color: Colors.teal,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    if (language == 'English' && az['repeats_english']!.isNotEmpty)
                                      Text(
                                        az['repeats_english'],
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.teal,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    const SizedBox(height: 12),

                                    // Reference - Language specific
                                    if (language == 'Urdu' && az['reference_urdu']!.isNotEmpty)
                                      Text(
                                        az['reference_urdu'],
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'NotoNastaliqUrdu',
                                          color: Colors.blueGrey,
                                        ),
                                      ),
                                    if (language == 'English' && az['reference_english']!.isNotEmpty)
                                      Text(
                                        az['reference_english'],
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
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 90,
                            child: Stack(
                              children: [
                                // Static Counter - Left side
                                Positioned(
                                  left: 0,
                                  top: 0,
                                  child: StaticCounter(
                                    currentCount: pageCounts[currentPage] ?? 0,
                                    onCountChanged: (count) => _onCountChanged(currentPage, count),
                                    backgroundColor: Colors.amberAccent,
                                    textColor: Colors.white,
                                  ),
                                ),
                                // Kids Image - Centered
                                Center(
                                  child: Image.asset(
                                    'assets/img/azkar_img.png',
                                    height: 80,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
               ],
            );
          },
        ),
      ),
    );
  }
}