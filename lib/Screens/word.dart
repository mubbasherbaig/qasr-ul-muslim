import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';

class WordsScreen extends StatefulWidget {
  const WordsScreen({super.key});

  @override
  State<WordsScreen> createState() => _WordsScreenState();
}

class _WordsScreenState extends State<WordsScreen> {
  @override
  Widget build(BuildContext context) {
    final pages = [
      Container(color: Colors.red),
      Container(color: Colors.yellow),
      Container(color: Colors.orange),
    ];

    return Builder(
        builder: (context) => LiquidSwipe(
              pages: pages,
              positionSlideIcon: 0.8,
              slideIconWidget: const Icon(Icons.arrow_back_ios),
              waveType: WaveType.liquidReveal,
              ignoreUserGestureWhileAnimating: true,
              enableSideReveal: true,
              enableLoop: false,
            ));
  }
}
