import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// Replace with your color constants if needed
const Color black = Colors.black;
const Color white = Colors.white;
const Color transparent = Colors.transparent;

class Qaida extends StatefulWidget {
  final String title;
  final String path;
  // 1) Optional: Let the parent specify which page to jump to for testing
  final int initialPage;

  const Qaida({
    Key? key,
    required this.title,
    required this.path,
    this.initialPage = 1, // default = page 1
  }) : super(key: key);

  @override
  State<Qaida> createState() => _QaidaState();
}

class _QaidaState extends State<Qaida> {
  late PdfViewerController _pdfViewerController;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();

    // 2) Jump to a desired page after the PDF has rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // If initialPage is > 1, jump
      if (widget.initialPage > 1) {
        _pdfViewerController.jumpToPage(widget.initialPage);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: black,
        foregroundColor: white,
        title: Text(widget.title),
      ),
      // 3) The body holds the PDF viewer & next/prev page arrows
      body: SizedBox(
        width: double.infinity,
        height: size.height,
        child: Stack(
          children: [
            // 4) PDF Viewer with horizontal scroll + Right-to-left direction
            Directionality(
              textDirection: TextDirection.rtl,
              child: SfPdfViewer.asset(
                widget.path,
                controller: _pdfViewerController,
                enableTextSelection: true,
                scrollDirection: PdfScrollDirection.horizontal,
              ),
            ),

            // 5) Next page arrow (since scrolling is horizontal & we set RTL,
            //    "centerLeft" arrow means "next" from the PDF's perspective)
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                color: Colors.grey.withOpacity(0.3),
                child: IconButton(
                  splashColor: transparent,
                  highlightColor: transparent,
                  onPressed: () {
                    _pdfViewerController.nextPage();
                  },
                  icon: const Icon(Icons.arrow_back_ios, color: black),
                ),
              ),
            ),

            // 6) Previous page arrow (right side)
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                color: Colors.grey.withOpacity(0.3),
                child: IconButton(
                  splashColor: transparent,
                  highlightColor: transparent,
                  onPressed: () {
                    _pdfViewerController.previousPage();
                  },
                  icon: const Icon(Icons.arrow_forward_ios, color: black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
