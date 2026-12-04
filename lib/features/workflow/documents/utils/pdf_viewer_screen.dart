import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerScreen extends StatelessWidget {
  final String title;
  final String base64Document;

  const PdfViewerScreen({
    super.key,
    required this.title,
    required this.base64Document,
  });

  @override
  Widget build(BuildContext context) {
    Uint8List bytes;

    try {
      bytes = base64Decode(
        base64Document.replaceAll(RegExp(r'\s+'), ''),
      );
    } catch (e) {
      return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: const Center(
          child: Text('Unable to open this document.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
      ),
      body: SfPdfViewer.memory(bytes),
    );
  }
}