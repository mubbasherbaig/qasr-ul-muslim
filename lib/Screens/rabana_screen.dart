import 'package:flutter/material.dart';
import '../Widgets/hive_listener_builder.dart';
import '../hive_data/rabana_dua.dart';

class RabanaCarouselScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color.fromARGB(255, 255, 234, 202),
            const Color.fromARGB(255, 239, 159, 0),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            "Rabana Duas",
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: HiveListenerBuilder<RabanaDua>(
          boxName: 'rabana_duas',
          builder: (context, box) {
            final rabanaList = box.values.toList()
              ..sort((a, b) => a.id.compareTo(b.id));

            if (rabanaList.isEmpty) {
              return Center(child: CircularProgressIndicator());
            }

            return PageView.builder(
              itemCount: rabanaList.length,
              itemBuilder: (context, index) {
                final dua = rabanaList[index];
                return Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 12),
                      SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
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
                                Text(
                                  dua.arabic,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Noor e Hina',
                                      color: Colors.orange),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  dua.urduTranslation,
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontFamily: 'NotoNastaliqUrdu',
                                      color: Colors.black),
                                ),
                                SizedBox(height: 20),
                                Text(
                                  dua.englishTranslation,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey[700]),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  dua.surahNumber,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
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
