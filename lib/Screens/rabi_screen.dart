import 'package:flutter/material.dart';
import '../Widgets/hive_listener_builder.dart';
import '../hive_data/rabi_dua.dart';

class RabiCarouselScreen extends StatelessWidget {
  const RabiCarouselScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE1BEE7), // light purple
            Color(0xFF7B1FA2), // deep purple
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "Rabi Duas",
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black
            ),
          ),
          centerTitle: true,
        ),
        body: HiveListenerBuilder<RabiDua>(
          boxName: 'rabi_duas',
          builder: (context, box) {
            final rabiList = box.values.toList()
              ..sort((a, b) => a.id.compareTo(b.id));

            if (rabiList.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return PageView.builder(
              itemCount: rabiList.length,
              itemBuilder: (context, index) {
                final dua = rabiList[index];
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Card containing the dua
                      Container(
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
                        child: SizedBox(
                          height: 430,
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                // Arabic text
                                Text(
                                  dua.arabic,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Noor e Hina',
                                      color: Colors.purple
                                  ),
                                ),
                                const SizedBox(height: 20),

                                // Urdu translation
                                Text(
                                  dua.urduTranslation,
                                  textAlign: TextAlign.right,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily: 'NotoNastaliqUrdu',
                                      color: Colors.black87
                                  ),
                                ),
                                const SizedBox(height: 20),

                                Text(
                                  dua.surahNumber,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Illustration at bottom
                      Image.asset(
                        'assets/img/azkar_img.png',
                        height: 80,
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}