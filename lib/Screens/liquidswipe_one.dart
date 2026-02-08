import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';
import 'package:quranic_words/Screens/word_details.dart';
import 'package:quranic_words/constants.dart';
import 'package:quranic_words/hive_data/quranic_word.dart';

class LiquidScreen extends StatefulWidget {
  final String urduheading;
  final String englishheading;
  final List<dynamic> names;

  const LiquidScreen({
    super.key,
    required this.urduheading,
    required this.englishheading,
    required this.names,
  });

  @override
  State<LiquidScreen> createState() => _LiquidScreenState();
}

class _LiquidScreenState extends State<LiquidScreen> {
  @override
  Widget build(BuildContext context) {
    if (widget.names.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.urduheading),
          backgroundColor: torquise,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, size: 80, color: Colors.grey),
              SizedBox(height: 20),
              Text(
                'No words found in this category',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(height: 10),
              Text(
                'Add words from the admin panel',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return LiquidSwipe(
      pages: [
        for (int i = 0; i < widget.names.length; i++)
          Builder(
            builder: (context) {
              final word = widget.names[i];

              // Handle both QuranicWord objects and raw Maps
              String getName() => word is QuranicWord ? word.name : (word["name"] ?? '');
              String getUrdu() => word is QuranicWord ? word.urdu : (word["urdu"] ?? '');
              String getEng() => word is QuranicWord ? word.eng : (word["eng"] ?? word["english"] ?? '');
              String getSubheading() => word is QuranicWord ? word.subheading : (word["subheading"] ?? '');
              String getG() => word is QuranicWord ? word.g : (word["g"] ?? '');

              return WordDetail(
                urduheading: widget.urduheading,
                engheading: widget.englishheading,
                subheading: getSubheading(),
                color: colors[i % colors.length],
                n: '${i + 1}',
                name: getName(),
                urdu: getUrdu(),
                eng: getEng().capitalize(),
                g: getG(),
              );
            },
          ),
      ],
      slideIconWidget: Icon(Icons.arrow_back, color: black),
      positionSlideIcon: 0.8,
      enableSideReveal: true,
      waveType: WaveType.liquidReveal,
      ignoreUserGestureWhileAnimating: true,
      enableLoop: false,
    );
  }
}