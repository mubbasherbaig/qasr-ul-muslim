import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants.dart';

class MyAppBar extends StatefulWidget {
  const MyAppBar({super.key, required this.index});
  final int index;
  @override
  State<MyAppBar> createState() => _MyAppBarState();
}

class _MyAppBarState extends State<MyAppBar> {
  String getText() {
    if (widget.index == 0) {
      return 'Quran';
    } else if (widget.index == 1) {
      return 'Hadith';
    } else if (widget.index == 2) {
      return 'Salam $sname,';
    } else if (widget.index == 3) {
      return 'Duas';
    } else if (widget.index == 4) {
      return 'Settings';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        height: size.height * 0.12,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
                child: Text(getText(),
                    style: TextStyle(fontSize: size.width * 0.06),
                    overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}
