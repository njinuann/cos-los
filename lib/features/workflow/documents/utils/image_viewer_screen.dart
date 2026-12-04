import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';

class ImageViewerScreen extends StatelessWidget {
  final String title;
  final String base64Document;

  const ImageViewerScreen({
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
      ),
      body: Center(
        child: InteractiveViewer(
          child: Image.memory(
            bytes,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}