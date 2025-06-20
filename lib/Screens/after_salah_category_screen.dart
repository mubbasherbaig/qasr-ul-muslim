import 'package:flutter/material.dart';
import 'aftersalahscreen.dart';
import '../constants.dart'; // For colors like white, orange, etc.

class AfterSalahCategoryScreen extends StatelessWidget {
  final Map<String, Map<String, dynamic>> categories;

  const AfterSalahCategoryScreen({
    Key? key,
    required this.categories,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    // ⬇️ Define your custom order here
    final List<String> customOrder = [
      'after_salah',
      'general',
      'after_fajr',
      'after_fajr_and_maghrib',
      'qunoot_witr',
      'after_witr',
      'istikhara',
      'acceptance'
      // Add more keys as needed
    ];

    // Sort categories by custom order
    final orderedEntries = customOrder
        .where((k) => categories.containsKey(k))
        .map((k) => MapEntry(k, categories[k]!))
        .toList();

    return Scaffold(
      backgroundColor: orange,
      body: Column(
        children: [
          // Header
          Container(
            width: size.width,
            padding: const EdgeInsets.only(top: 36, left: 8, bottom: 12),
            color: orange,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_ios_new_rounded, color: white),
                ),
                Text('After Salah Azkar',
                    style: TextStyle(
                        color: white,
                        fontWeight: FontWeight.bold,
                        fontSize: size.width * 0.055)),
              ],
            ),
          ),

          // White Rounded Container
          Expanded(
            child: Container(
              width: size.width,
              decoration: BoxDecoration(
                color: white,
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(24),
                    topLeft: Radius.circular(24)),
              ),
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: orderedEntries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, i) {
                  final key = orderedEntries[i].key;
                  final category = orderedEntries[i].value;

                  final titleUr = category['title_urdu'] as String? ?? key;
                  final titleEn = category['title_english'] as String? ?? '';
                  final steps = List<Map<String, dynamic>>.from(
                    (category['data'] as List<dynamic>? ?? [])
                        .map((e) => Map<String, dynamic>.from(e as Map)),
                  );

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AfterSalahScreen(
                            steps: steps,
                            titleEng: titleEn,
                            titleUrdu: titleUr,
                          ),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 5,
                      shadowColor: Colors.grey.withOpacity(0.4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border(
                            right: BorderSide(
                                color: orange.withOpacity(0.8), width: 6),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                titleUr,
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: orange,
                                  fontFamily: 'Noor e Hina',
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                titleEn,
                                style: const TextStyle(
                                    fontSize: 16, color: Colors.grey),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
