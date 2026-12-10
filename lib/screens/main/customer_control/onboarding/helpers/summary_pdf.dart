import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' show Offset, Rect, Size;

import 'package:image_picker/image_picker.dart'; // XFile
import 'package:syncfusion_flutter_pdf/pdf.dart';
///TOUCHED BY CLAUDE
///NOT MY HAND
/// Builds a PDF (Syncfusion) from the summary's collected values.
///
/// `values` is the same map the summary screen shows:
///   { stepName: Map | List<Map> | Map<String, XFile> | null }
///
/// Syncfusion has no automatic widget layout, so this class measures each
/// piece of text and starts a new page itself when something won't fit.
class StepSummaryPdf {
  StepSummaryPdf._();

  static const double _margin = 32;

  static Future<Uint8List> build({
    required Map<String, dynamic> values,
    required String Function(String key) labelOf,
    required String Function(String step, String key, dynamic value) format,
    Set<String> hiddenKeys = const {},
    String title = 'Application Summary',
    // Optional: bytes of a bundled TTF (e.g. Noto Sans) for non-Latin text.
    List<int>? fontBytes,
  }) async {
    // Preload images first. Syncfusion supports JPEG and PNG only.
    final images = <String, Map<String, PdfBitmap>>{};
    
    for (final e in values.entries) {
      print("KEYS: ${e.key}");
      final v = e.value;
      print("MAGIK_MAP: ${v}");
      if (v is Map && v.isNotEmpty){//v.values.every((x) => x is Uint8List)) {
        final loaded = <String, PdfBitmap>{};
        String? imgKey;
        for (final f in v.entries) {

          if(((f.key.toString()=="photo"||f.key.toString()=="signature")||(f.key.toString()=="identificationFront"||f.key.toString()=="identificationBack"))){
            print("YOUR KEYS "+f.key.toString());
            
            try {

            loaded[f.key.toString()] =
                PdfBitmap(await (f.value as Uint8List)/*.readAsBytes()*/);
                imgKey = e.key;
                //images[e.key] = loaded;
            } 
            catch (_) {
              // Unsupported format (e.g. WebP) or file gone: skip this image.
            }
          }
          
          
        }
        if(imgKey!=null){
          images[e.key] = loaded;
        }
        
      }
    }

    final doc = PdfDocument();
    doc.pageSettings.size = PdfPageSize.a4;
    doc.pageSettings.margins.all = 0; // margins are handled below
    final pageW = doc.pageSettings.size.width;
    final pageH = doc.pageSettings.size.height;
    final contentW = pageW - _margin * 2;
    final bottomLimit = pageH - 44; // leave room for the footer

    // ───────────── fonts / colours ─────────────
    PdfFont font(double size, {bool bold = false}) {
      final style = bold ? PdfFontStyle.bold : PdfFontStyle.regular;
      return fontBytes == null
          ? PdfStandardFont(PdfFontFamily.helvetica, size, style: style)
          : PdfTrueTypeFont(fontBytes, size, style: style);
    }

    final titleF = font(20, bold: true);
    final smallF = font(9);
    final sectionF = font(10.5, bold: true);
    final labelF = font(9.5);
    final valueF = font(10.5, bold: true);
    final tagF = font(9, bold: true);
    final noteF = font(10);

    final navy = PdfSolidBrush(PdfColor(11, 42, 91));
    final dark = PdfSolidBrush(PdfColor(30, 30, 30));
    final grey = PdfSolidBrush(PdfColor(110, 110, 110));
    final band = PdfSolidBrush(PdfColor(232, 238, 248));
    final linePen = PdfPen(PdfColor(210, 210, 210));

    // Standard fonts lack some symbols (e.g. the em dash), so normalise.
    String clean(String s) => s.replaceAll('—', '-');

    // ───────────── page footer: "Page x of y" ─────────────
    final footer = PdfPageTemplateElement(Rect.fromLTWH(0, 0, pageW, 34));
    PdfCompositeField(
      font: smallF,
      brush: grey,
      text: 'Page {0} of {1}',
      fields: [
        PdfPageNumberField(font: smallF, brush: grey),
        PdfPageCountField(font: smallF, brush: grey),
      ],
    ).draw(footer.graphics, Offset(pageW - _margin - 70, 10));
    doc.template.bottom = footer;

    // ───────────── cursor ─────────────
    var page = doc.pages.add();
    var y = _margin;

    void ensure(double height) {
      if (y + height > bottomLimit) {
        page = doc.pages.add();
        y = _margin;
      }
    }

    double measure(PdfFont f, String text, double width) =>
        f.measureString(text, layoutArea: Size(width, 0)).height;

    // ───────────── building blocks ─────────────
    void note(String text) {
      final t = clean(text);
      final h = measure(noteF, t, contentW);
      ensure(h + 8);
      page.graphics.drawString(t, noteF,
          brush: grey, bounds: Rect.fromLTWH(_margin, y, contentW, h));
      y += h + 8;
    }

    void sectionHeader(String name) {
      ensure(70); // keep the header with at least its first rows
      page.graphics.drawRectangle(
          brush: band, bounds: Rect.fromLTWH(_margin, y, contentW, 22));
      page.graphics.drawString(clean(name.toUpperCase()), sectionF,
          brush: navy,
          bounds: Rect.fromLTWH(_margin + 8, y + 5, contentW - 16, 14));
      y += 30;
    }

    void row(String step, String key, dynamic value) {
      final label = clean(labelOf(key));
      final text = clean(format(step, key, value));
      final labelW = contentW * 0.4 - 8;
      final valueW = contentW * 0.6 - 8;
      final h = math.max(
          measure(labelF, label, labelW), measure(valueF, text, valueW));
      ensure(h + 6);
      page.graphics.drawString(label, labelF,
          brush: grey, bounds: Rect.fromLTWH(_margin, y, labelW, h));
      page.graphics.drawString(text, valueF,
          brush: dark,
          bounds: Rect.fromLTWH(_margin + contentW * 0.4, y, valueW, h));
      y += h + 6;
    }

    void entry(String step, Map<String, dynamic> map, {String? tag}) {
      if (tag != null) {
        ensure(30);
        page.graphics.drawString(tag, tagF,
            brush: grey, bounds: Rect.fromLTWH(_margin, y, contentW, 12));
        y += 15;
      }
      var any = false;
      for (final e in map.entries) {
        print("ABSORBED KEYS: ${e.key}->${e.value}");
        if (hiddenKeys.contains(e.key)) continue;
        any = true;
        row(step, e.key, e.value);
      }
      if (!any) note('No details entered');
      // thin separator between entries
      ensure(12);
      page.graphics.drawLine(
          linePen, Offset(_margin, y + 2), Offset(_margin + contentW, y + 2));
      y += 10;
    }

    void imageGrid(Map<String, PdfBitmap> imgs) {
      print("ALL IMAGES: ${imgs}");
      const box = 150.0, gap = 12.0, labelH = 18.0;
      var x = _margin;
      ensure(box + labelH);
      for (final e in imgs.entries) {
        print("[TRACKING_IMAGE_KEY] ${e.key}");
        if (x + box > _margin + contentW + 0.1) {
          x = _margin;
          y += box + labelH + gap;
          ensure(box + labelH);
        }
        final bmp = e.value;
        page.graphics.drawRectangle(
            pen: linePen, bounds: Rect.fromLTWH(x, y, box, box));
        // Fit inside the box, keeping the aspect ratio.
        final scale = math.min(box / bmp.width, box / bmp.height);
        final w = bmp.width * scale, h = bmp.height * scale;
        page.graphics.drawImage(
            bmp, Rect.fromLTWH(x + (box - w) / 2, y + (box - h) / 2, w, h));
        page.graphics.drawString(clean(labelOf(e.key)), tagF,
            brush: dark, bounds: Rect.fromLTWH(x, y + box + 4, box, 14));
        x += box + gap;
      }
      y += box + labelH + gap;
    }

    // ───────────── title ─────────────
    page.graphics.drawString(clean(title), titleF,
        brush: navy, bounds: Rect.fromLTWH(_margin, y, contentW, 26));
    y += 28;
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    page.graphics.drawString(
        'Generated ${now.year}-${two(now.month)}-${two(now.day)} '
        '${two(now.hour)}:${two(now.minute)}',
        smallF,
        brush: grey,
        bounds: Rect.fromLTWH(_margin, y, contentW, 12));
    y += 22;

    // ───────────── sections ─────────────
    for (final e in values.entries) {
      final name = e.key;
      final value = e.value;
      sectionHeader(name);
      print("TRACKING_KEY: ${name}");
      print("TRACKING_VALUES: ${value}");
      print("IMAGES_TRACK: ${images.keys}");
      if (images.containsKey(name)) {
        final imgs = images[name]!;
        imgs.isEmpty ? note('No images added') : imageGrid(imgs);
      } else if (value == null) {
        note('Not available');
      } else if (value is Map) {
        print("INNER_TRACKING_VALUES: ${value}");
        entry(name, Map<String, dynamic>.from(value));
      } else if (value is List) {
        if (value.isEmpty) {
          note('None added');
        } 
        else {
          for (var i = 0; i < value.length; i++) {
            //print("TRACKING_KEY: ${name}");
            print("TRACKING_VALUES: ${value}");
            if (value[i] is Map) {
              //Map<String, dynamic> innerVals = Map<String, dynamic>.from(value[i] as Map);
            
              entry(name, Map<String, dynamic>.from(value[i] as Map),
                    tag: value.length > 1 ? '#${i + 1}' : null);
            }
          }
          
        }
      } else {
        note(format(name, '', value));
      }
    }

    final bytes = await doc.save();
    doc.dispose();
    return Uint8List.fromList(bytes);
  }
}