import 'package:flutter/material.dart';

class RabanaCarouselScreen extends StatelessWidget {
  final List<Map<String, String>> rabanaList;

  RabanaCarouselScreen({required this.rabanaList});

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
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          centerTitle: true,
        ),
        body: rabanaList.isEmpty  // ✅ Check if list is empty
            ? Center(
          child: CircularProgressIndicator(), // Show loader if data is empty
        )
            : PageView.builder(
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
                              rabanaList[index]['arabic'] ?? '',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                            ),
                            SizedBox(height: 10),
                            Text(
                              rabanaList[index]['urdu_translation'] ?? '',
                              textAlign: TextAlign.right,
                              style: TextStyle(fontSize: 18, fontFamily: 'NotoNastaliqUrdu', color: Colors.black),
                            ),
                            SizedBox(height: 20),
                            Text(
                              rabanaList[index]['english_translation'] ?? '',
                              textAlign: TextAlign.left,
                              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.grey[700]),
                            ),
                            SizedBox(height: 10),
                            Text(
                              dua['surah_number'] ?? '',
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
                  SizedBox(height: 20),
                  Image.asset(
                    'assets/img/azkar_img.png',
                    height: 80,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
