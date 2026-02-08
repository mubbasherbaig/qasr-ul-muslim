// import 'package:flutter/material.dart';
//
// class AzkarCarouselScreen extends StatelessWidget {
//   final List<Map<String, String>> azkarList;
//
//   AzkarCarouselScreen({required this.azkarList});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color.fromARGB(255, 147, 254, 197), // Light green
//               Color.fromARGB(255, 0, 107, 50),    // Dark green
//             ],
//           ),
//         ),
//     child: Scaffold(
//       backgroundColor: Colors.transparent,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//
//         title: Text(
//           "Morning & Evening Azkar",
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body: PageView.builder(
//         itemCount: azkarList.length,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: EdgeInsets.all(20),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//
//                 Text(
//                   azkarList[index]['name'] ?? 'Dua', // Use name from database
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
//                 ),
//                 SizedBox(height: 10),
//
//                 Container(
//                   padding: EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black26,
//                         blurRadius: 8,
//                         offset: Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: SizedBox(
//                     height: 430,
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           Text(
//                             azkarList[index]['arabic'] ?? '',
//                             textAlign: TextAlign.center,
//                             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
//                           ),
//                           SizedBox(height: 10),
//                           Text(
//                             azkarList[index]['urdu'] ?? '',
//                             textAlign: TextAlign.right,
//                             style: TextStyle(fontSize: 18, fontFamily: 'NotoNastaliqUrdu', color: Colors.black),
//                           ),
//                           SizedBox(height: 20),
//                           Text(
//                             azkarList[index]['english'] ?? '',
//                             textAlign: TextAlign.left,
//                             style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.grey[700]),
//                           ),
//                           SizedBox(height: 10),
//                           Text(
//                             azkarList[index]['repeats'] ?? '',
//                             textAlign: TextAlign.center,
//                             style: TextStyle(fontSize: 14, color: Colors.blueGrey),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 SizedBox(height: 20),
//                 Image.asset(
//                   'assets/img/azkar_img.png',
//                   height: 80,
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     )
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../Widgets/hive_listener_builder.dart';
import '../hive_data/azkar.dart';

class AzkarCarouselScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 147, 254, 197),
            Color.fromARGB(255, 0, 107, 50),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            "Morning & Evening Azkar",
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
        ),
        body: HiveListenerBuilder<Azkar>(
          boxName: 'azkar_data',
          builder: (context, box) {
            final azkarList = box.values.toList();

            if (azkarList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.white), // ← Loading
                    SizedBox(height: 20),
                    Text(
                      'Loading Azkar...',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              );
            }

            return PageView.builder(
              itemCount: azkarList.length,
              itemBuilder: (context, index) {
                final azkar = azkarList[index];

                return Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                         'Dua',
                        // Use name from database
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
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
                                  azkar.arabic,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Noor e Hina',
                                      color: Colors.green),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  azkar.urdu,
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontFamily: 'NotoNastaliqUrdu',
                                      color: Colors.black),
                                ),
                                SizedBox(height: 20),
                                Text(
                                  azkar.english,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey[700]),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  azkar.repeats,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 14, color: Colors.blueGrey),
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
