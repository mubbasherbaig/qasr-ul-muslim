import 'package:flutter/material.dart';

import '../constants.dart';

class HomeBoxes extends StatelessWidget {
  const HomeBoxes(
      {super.key,
      required this.size,
      required this.img,
      required this.engText,
      required this.urduText,
      required this.color1,
      required this.color2,
      required this.shadow});

  final Size size;
  final String img, engText, urduText;
  final Color color1, color2, shadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.width * 0.45,
      height: size.width * 0.45,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
              color: shadow,
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 2) // changes position of shadow
              ),
        ],
        gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[color1, color2]),
        // color: torquise,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: size.width * 0.2,
                width: size.width * 0.2,
                child: Image.asset(
                  img,
                  fit: BoxFit.contain,
                ),
              ),
              Text(
                engText,
                textAlign: TextAlign.center,
                overflow: TextOverflow.clip,
                style: TextStyle(
                    color: white,
                    fontWeight: FontWeight.w500,
                    fontSize: size.width * 0.05),
              ),
              Text(
                urduText,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: white,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Noor e Hina',
                    fontSize: size.width * 0.05),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
