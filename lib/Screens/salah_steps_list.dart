import 'package:flutter/material.dart';
import 'package:quranic_words/Screens/salah_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';
import '../Widgets/hive_listener_builder.dart';

class SalahStepsListScreen extends StatefulWidget {
  const SalahStepsListScreen({Key? key}) : super(key: key);

  @override
  State<SalahStepsListScreen> createState() => _SalahStepsListScreenState();
}

class _SalahStepsListScreenState extends State<SalahStepsListScreen> {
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
    final Color themeColor = const Color(0xFF26C6DA);

    return Scaffold(
      appBar: AppBar(
        title: Text(language == 'English' ? 'Salah Steps' : 'نماز کے مراحل'),
        backgroundColor: themeColor,
        centerTitle: true,
        elevation: 0,
      ),
      body: HiveListenerBuilderUntyped(
        boxName: 'salah_azkar',
        builder: (context, box) {
          final rawData = box.get('salah');

          if (rawData == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = Map<String, dynamic>.from(rawData as Map);
          final steps = (data['data'] as List?) ?? [];

          if (steps.isEmpty) {
            return const Center(child: Text('No salah steps found'));
          }

          return Container(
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
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: steps.length,
              itemBuilder: (context, index) {
                final step = Map<String, dynamic>.from(steps[index] as Map);
                final stepId = step['step_id'] as int? ?? index + 1;
                final titleEn = step['title_english'] ?? '';
                final titleUr = step['title_urdu'] ?? '';

                // Count how many items in this step
                final items = (step['data'] as List?) ?? [];
                final itemCount = items.length;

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
                          builder: (_) => SalahStepDetailScreen(
                            stepData: step,
                            stepIndex: index,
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
                          // Step number circle
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: themeColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '$stepId',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Step title - BOTH languages
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // English title
                                Text(
                                  titleEn,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                // Urdu title
                                Text(
                                  titleUr,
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
                                      ? '$itemCount part${itemCount > 1 ? 's' : ''}'
                                      : 'حصے $itemCount',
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