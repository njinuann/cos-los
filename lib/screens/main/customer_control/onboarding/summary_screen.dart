import 'dart:io';

import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/summary_pdf.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/widget_helpers.dart';
import 'package:path_provider/path_provider.dart'; 

import 'data.dart';
///Caution!!! Touched By Claude
///Not My Hand
typedef ValueResolver = String? Function(
    String stepName, String key, dynamic value);

class StepSummaryScreen extends StatefulWidget {
  final List<GlobalKey> stepKeys;
  final List<String> stepNames;


  final void Function(int stepIndex)? onEdit;

 
  final void Function(Map<String, dynamic> values)? onSubmit;


  final Map<String, String> fieldLabels;

 
  final Set<String> hiddenKeys;

  final ValueResolver? valueResolver;

  const StepSummaryScreen({
    super.key,
    required this.stepKeys,
    required this.stepNames,
    this.onEdit,
    this.onSubmit,
    this.fieldLabels = const {},
    this.hiddenKeys = const {},
    this.valueResolver,
  });

  @override
  State<StepSummaryScreen> createState() => _StepSummaryScreenState();
}

class _StepSummaryScreenState extends State<StepSummaryScreen> {
  late Map<String, dynamic> _values;
  bool _exporting = false;
  @override
  void initState() {
    super.initState();
    _values = _collect();
  }

  Future<void> _exportPdf() async {
    if (_exporting) return;
    setState(() => _exporting = true);
    try {
      final bytes = await StepSummaryPdf.build(
        values: _values,
        labelOf: (k) => widget.fieldLabels[k] ?? _prettify(k),
        format: _format,
        hiddenKeys: widget.hiddenKeys,
      );
      final dir = await getDownloadsDirectory(); //getTemporaryDirectory();
      print("Downloads Directory: ${dir}");
      final file = File('${dir?.path}/application-summary.pdf');
      await file.writeAsBytes(bytes, flush: true);
      /*
      await SharePlus.instance.share(ShareParams(
        files: [XFile(file.path, mimeType: 'application/pdf')],
        subject: 'Application summary',
      ))*/;
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not create the PDF. Please try again.')),
      );
      debugPrint('[SUMMARY_PDF] $e');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Map<String, dynamic> _collect() {
    final result = <String, dynamic>{};
    for (var i = 0; i < widget.stepKeys.length; i++) {
      final name = i < widget.stepNames.length ? widget.stepNames[i] : 'Step ${i + 1}';
      final Object? state = widget.stepKeys[i].currentState; 

      Object? values;
      if (state is MultiEntryStep) {
        values = state.getValues();
      } else if (state is StepFormState) {
        values = state.globalFormKey.currentState?.instantValue;
      } 
      result[name] = values;
    }
    return result;
  }

  void _refresh() => setState(() => _values = _collect());

  // ───────────── build ─────────────
  @override
  Widget build(BuildContext context) {
    final entries = _values.entries.toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        title: const Text('Review & Confirm'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: _refresh,
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        itemBuilder: (context, i) =>
            _section(i, entries[i].key, entries[i].value),
      ),
      bottomNavigationBar: widget.onSubmit == null
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                   style: FilledButton.styleFrom(backgroundColor: AppColors.navy),
                  onPressed: (){_exportPdf().then((onValue){
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Exporting PDF Success')),
                      );
                  });}, //=> widget.onSubmit!(_values),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Confirm & submit'),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _section(int index, String name, dynamic value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color.fromRGBO(0, 0, 235, 0.11)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name.toUpperCase(),
                  style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: .6),
                ),
              ),
              if (widget.onEdit != null)
                TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    widget.onEdit!(index);
                  },
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Edit'),
                ),
            ],
          ),
          const Divider(height: 16, color: AppColors.blueLight, thickness: 1.5),
          _content(name, value),
        ],
      ),
    );
  }

  Widget _content(String step, dynamic value) {
    if (value == null) {
      return _note('Not available. Open this step to fill it in.');
    }

    if (value is Map) {
      final rows = _rows(step, Map<String, dynamic>.from(value));
      return rows.isEmpty ? _note('No details entered') : Column(children: rows);
    }

    if (value is List) {
      if (value.isEmpty) return _note('None added');
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var j = 0; j < value.length; j++) ...[
            if (value.length > 1)
              Padding(
                padding: EdgeInsets.only(top: j == 0 ? 0 : 12, bottom: 4),
                child: Text('#${j + 1}',
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textMuted)),
              ),
            if (value[j] is Map) ..._rows(step, Map<String, dynamic>.from(value[j] as Map)),
            if (j < value.length - 1) const Divider(height: 20),
          ],
        ],
      );
    }

    return _note(_format(step, '', value));
  }

  List<Widget> _rows(String step, Map<String, dynamic> map) {

    for (final e in map.entries){
      print("FLY_KEYS --> ${e.key}");
    }
    return [
      for (final e in map.entries)
  
        if (!widget.hiddenKeys.contains(e.key)&&e.value!=null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Text(
                    widget.fieldLabels[e.key] ?? _prettify(e.key),
                    style: const TextStyle(
                        fontSize: 12.5, color: AppColors.textMuted),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 6,
                  child: (e.key!="photo"&&e.key!="signature"&&e.key!="identificationFront"&&e.key!="identificationBack")?Text(
                    _format(step, e.key, e.value),
                    style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.navy),
                  ):Column(mainAxisAlignment: MainAxisAlignment.start ,children:[const SizedBox(width: 12),Image.memory(e.value,alignment: Alignment.centerLeft)]),
                ),
              ],
            ),
          )
          
          ,
    ];
  }

  Widget _note(String text) => Text(text,
      style: const TextStyle(
          fontSize: 13,
          fontStyle: FontStyle.italic,
          color: AppColors.textMuted));


  String _prettify(String key) {
    final spaced = key
        .replaceAll('_', ' ')
        .replaceAllMapped(
            RegExp(r'([a-z0-9])([A-Z])'), (m) => '${m[1]} ${m[2]}');
    return spaced
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  String _format(String step, String key, dynamic v) {
    final custom = widget.valueResolver?.call(step, key, v);
    if (custom != null) return custom;

    if (v == null) return '—';
    if (v is String) return v.trim().isEmpty ? '—' : v.trim();
    if (v is bool) return v ? 'Yes' : 'No';
    if (v is num) return _group(v);
    if (v is DateTime) return v.toIso8601String().split('T').first;
    if (v is Iterable) return v.isEmpty ? '—' : v.map((e) => e.toString()).join(', ');
    return v.toString();
  }

  String _group(num n) {
    final s = (n % 1 == 0) ? n.toInt().toString() : n.toString();
    final parts = s.split('.');
    final whole = parts[0].replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},');
    return parts.length > 1 ? '$whole.${parts[1]}' : whole;
  }
}