// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'package:quranic_words/constants.dart';

class Qaida extends StatefulWidget {
  final String title, path;
  const Qaida({
    super.key,
    required this.title,
    required this.path,
  });

  @override
  State<Qaida> createState() => _QaidaState();
}

class _QaidaState extends State<Qaida> {
  late PdfViewerController pdfViewerController;

  @override
  void initState() {
    pdfViewerController = PdfViewerController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: black,
        foregroundColor: white,
        title: Text(widget.title),
      ),
      body: SizedBox(
        width: double.infinity,
        height: size.height * 0.95,
        child: Stack(
          children: [
            Directionality(
              textDirection: TextDirection.rtl,
              child: SfPdfViewer.asset(
                controller: pdfViewerController,
                widget.path,
                enableTextSelection: true,
                scrollDirection: PdfScrollDirection.horizontal,
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                color: Colors.grey.withOpacity(0.6),
                child: IconButton(
                    splashColor: transparent,
                    highlightColor: transparent,
                    onPressed: () {
                      pdfViewerController.nextPage();
                    },
                    icon: Icon(
                      Icons.arrow_back_ios,
                      color: black,
                    )),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                color: Colors.grey.withOpacity(0.6),
                child: IconButton(
                    splashColor: transparent,
                    highlightColor: transparent,
                    onPressed: () {
                      pdfViewerController.previousPage();
                    },
                    icon: Icon(
                      Icons.arrow_forward_ios,
                      color: black,
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
