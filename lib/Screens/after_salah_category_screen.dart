import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Widgets/hive_listener_builder.dart';
import 'aftersalahscreen.dart';

class AfterSalahCategoryScreen extends StatefulWidget {
  const AfterSalahCategoryScreen({Key? key}) : super(key: key);

  @override
  State<AfterSalahCategoryScreen> createState() => _AfterSalahCategoryScreenState();
}

class _AfterSalahCategoryScreenState extends State<AfterSalahCategoryScreen> {
  String? language;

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
    final Color themeColor = const Color(0xFFFFA726);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == 'English' ? 'After Salah Azkar' : 'نماز کے بعد کے اذکار'),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: HiveListenerBuilderUntyped(
        boxName: 'salah_azkar',
        builder: (context, box) {
          final rawData = box.get('after_salah');

          if (rawData == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = Map<String, dynamic>.from(rawData as Map);
          final rawCategories = data['categories'] as Map?;

          if (rawCategories == null || rawCategories.isEmpty) {
            return const Center(child: Text('No categories found'));
          }

          final categories = rawCategories.map(
                (k, v) => MapEntry(k.toString(), Map<String, dynamic>.from(v as Map)),
          );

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
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final entry = categories.entries.elementAt(index);
                final categoryKey = entry.key;
                final categoryData = entry.value;
                final titleEng = categoryData['title_english'] ?? categoryKey;
                final titleUrdu = categoryData['title_urdu'] ?? '';
                final steps = (categoryData['data'] as List?) ?? [];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AfterSalahScreen(
                            categoryKey: categoryKey,
                            titleEng: titleEng,
                            titleUrdu: titleUrdu,
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border(
                          left: BorderSide(width: 6, color: themeColor),
                        ),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Number circle (like Adhan and Salah)
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: themeColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Titles - BOTH languages
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // English title
                                Text(
                                  titleEng,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                // Urdu title
                                Text(
                                  titleUrdu,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black54,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                                const SizedBox(height: 6),
                                // Item count
                                Text(
                                  language == 'English'
                                      ? '${steps.length} azkar'
                                      : 'اذکار ${steps.length}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Arrow icon
                          Icon(
                            language == 'English'
                                ? Icons.arrow_forward_ios
                                : Icons.arrow_back_ios,
                            color: themeColor,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}