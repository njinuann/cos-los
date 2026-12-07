import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';
import 'data.dart'; // AppColors
//import 'lookups.dart'; // LookupItem, Lookups, LookupService (shared with the other screens)

// constructor: required this.relationships,
// fromJson:    relationships: _list(j['relationships']),
/// One next-of-kin card. Each entry owns its own form key, so it validates
/// independently and keeps its text when another entry is removed.
/// 
///
class LookupItem {
  final String code;
  final String name;
  const LookupItem({required this.code, required this.name});

  // Adjust the keys to match your API response.
  factory LookupItem.fromJson(Map<String, dynamic> j) => LookupItem(
        code: j['code'].toString(),
        name: j['name'].toString(),
      );

  // CustomDropdown displays toString() by default.
  @override
  String toString() => name;

  @override
  bool operator ==(Object other) => other is LookupItem && other.code == code;

  @override
  int get hashCode => code.hashCode;
}
class _KinEntry {
  final int id;
  final formKey = GlobalKey<FormBuilderState>();
  LookupItem? relationship;
  _KinEntry(this.id);

  bool get hasData =>
      relationship != null ||
      (formKey.currentState?.instantValue.values
              .any((v) => v != null && v.toString().trim().isNotEmpty) ??
          false);
}

class Lookups {
  final List<LookupItem> titles;
  final List<LookupItem> categories;
  final List<LookupItem> customerTypes;
  final List<LookupItem> maritalStatuses;
  final List<LookupItem> relationships;

  const Lookups({
    required this.titles,
    required this.categories,
    required this.customerTypes,
    required this.maritalStatuses,
    required this.relationships,
  });

  static List<LookupItem> _list(dynamic raw) => (raw as List)
      .map((e) => LookupItem.fromJson(e as Map<String, dynamic>))
      .toList();

  // Adjust the keys to match your API response.
  factory Lookups.fromJson(Map<String, dynamic> j) => Lookups(
        titles: _list(j['titles']),
        categories: _list(j['categories']),
        customerTypes: _list(j['customerTypes']),
        maritalStatuses: _list(j['maritalStatuses']),
        relationships: _list(j['relationships']),
      );
}

// ───────────── service ─────────────
class LookupService {
  static const _url = 'http://10.0.2.2:8080/los/api/v1/auth/relationships';

  static Future<Lookups> fetch() async {
    final res = await http
        .get(Uri.parse(_url))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('Failed to load lookups (${res.statusCode})');
    }
    return Lookups.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}

class NextOfKinUI extends StatefulWidget {
  const NextOfKinUI({super.key});

  @override
  State<NextOfKinUI> createState() => NextOfKinState();
}

class NextOfKinState extends State<NextOfKinUI> {
  static const _maxEntries = 5;

  late Future<Lookups> _lookups;
  final List<_KinEntry> _entries = [];
  int _nextId = 0;

  @override
  void initState() {
    super.initState();
    _lookups = LookupService.fetch();
    _entries.add(_KinEntry(_nextId++)); // start with one entry
  }

  void _retry() => setState(() => _lookups = LookupService.fetch());

  /// Call from the parent's Next/Submit button via a GlobalKey.
  /// Returns one map per next of kin, or null if any entry is invalid.
  List<Map<String, dynamic>>? validateAndGetValues() {
    final result = <Map<String, dynamic>>[];
    _KinEntry? firstInvalid;

    // Validate every entry (no early exit) so all errors show at once.
    for (final e in _entries) {
      final ok = e.formKey.currentState?.saveAndValidate() ?? false;
      if (!ok) {
        firstInvalid ??= e;
        continue;
      }
      result.add({
        ...e.formKey.currentState!.value,
        'relationship': e.relationship?.code,
      });
    }

    if (firstInvalid != null) {
      final ctx = firstInvalid.formKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(ctx,
            duration: const Duration(milliseconds: 300),
            alignment: 0.05);
      }
      return null;
    }
    return result;
  }

  // ───────────── add / remove ─────────────
  void _add() {
    if (_entries.length >= _maxEntries) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You can add up to $_maxEntries next of kin')),
      );
      return;
    }
    setState(() => _entries.add(_KinEntry(_nextId++)));
  }

  Future<void> _remove(_KinEntry entry) async {
    if (_entries.length <= 1) return;
    if (entry.hasData) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Remove next of kin?'),
          content: const Text('The details entered for this person will be lost.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel')),
            TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Remove')),
          ],
        ),
      );
      if (confirm != true) return;
    }
    if (!mounted) return;
    setState(() => _entries.remove(entry));
  }

  // ───────────── build ─────────────
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Lookups>(
      future: _lookups,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError || !snap.hasData) return _errorView();
        return _body(snap.data!);
      },
    );
  }

  Widget _errorView() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Column(
          children: [
            const Icon(Icons.cloud_off, size: 40, color: AppColors.textMuted),
            const SizedBox(height: 12),
            const Text('Could not load form options.'),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _body(Lookups l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        for (var i = 0; i < _entries.length; i++)
          _entryCard(_entries[i], i, l),
        OutlinedButton.icon(
          style: TextButton.styleFrom(backgroundColor: Colors.indigo,
                              foregroundColor: Colors.white),
          onPressed: _add,
          icon: const Icon(Icons.person_add_alt_1_outlined),
          label: Text(
      
              'Add another next of kin (${_entries.length} of $_maxEntries)'),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _entryCard(_KinEntry entry, int index, Lookups l) {
    return /*Container(
      // ValueKey keeps each card's state attached to its entry when others are removed.
      key: ValueKey(entry.id),
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color.fromRGBO(0, 0, 235, 0.11)),
      ),
      child: */FormBuilder(
        key: entry.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'NEXT OF KIN ${index + 1}',
                    style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: .6),
                  ),
                ),
                if (_entries.length > 1)
                  IconButton(
                    style: TextButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                              foregroundColor: Colors.white),
                    tooltip: 'Remove',
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.textMuted),
                    onPressed: () => _remove(entry),
                  ),
              ],
            ),
            const Divider(height: 16, color: AppColors.blueLight, thickness: 1.5),
            const SizedBox(height: 8),
            _textField('First Name', 'first_name'),
            _textField('Middle Name', 'middle_name', required: false),
            _textField('Surname', 'surname'),
            _lookupDropdown(
              'Relationship',
              'Select Next Of Kin Relationship',
              l.relationships,
              entry.relationship,
              (v) => entry.relationship = v,
            ),
            _textField(
              'Phone Number',
              'phone_number',
              keyboardType: TextInputType.phone,
              capitalization: TextCapitalization.none,
              formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))],
              extraValidators: [
                FormBuilderValidators.match(RegExp(r'^\+?[0-9]{9,15}$'),
                    errorText: 'Enter a valid phone number'),
              ],
            ),
            _textField(
              'Email',
              'email',
              required: false,
              keyboardType: TextInputType.emailAddress,
              capitalization: TextCapitalization.none,
              extraValidators: [
                FormBuilderValidators.email(errorText: 'Enter a valid email'),
              ],
            ),
          ],
        ),
      );
   // );
  }

  // ───────────── helpers ─────────────
  Widget _lookupDropdown(
    String label,
    String hint,
    List<LookupItem> items,
    LookupItem? selected,
    void Function(LookupItem?) assign, {
    bool required = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label, required: required),
          const SizedBox(height: 8),
          CustomDropdown<LookupItem>(
            hintText: items.isEmpty ? 'No options available' : hint,
            items: items,
            initialItem: selected,
            enabled: items.isNotEmpty,
            validateOnChange: true,
            validator: (v) => (required && v == null) ? 'Required' : null,
            decoration: CustomDropdownDecoration(
              closedBorder: Border.all(
                color: const Color.fromRGBO(0, 0, 235, 0.11),
                width: 1.0,
              ),
              closedBorderRadius: BorderRadius.circular(8.0),
              headerStyle: const TextStyle(fontWeight: FontWeight.normal),
            ),
            onChanged: (v) => assign(v),
          ),
        ],
      ),
    );
  }

  Widget _textField(
    String label,
    String name, {
    bool required = true,
    TextInputType keyboardType = TextInputType.name,
    TextCapitalization capitalization = TextCapitalization.words,
    List<TextInputFormatter>? formatters,
    List<FormFieldValidator<String>> extraValidators = const [],
  }) {
    final validators = <FormFieldValidator<String>>[
      if (required)
        FormBuilderValidators.required(errorText: 'Please provide a value'),
      ...extraValidators,
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label, required: required),
          const SizedBox(height: 8),
          FormBuilderTextField(
            name: name,
            cursorColor: Colors.black,
            keyboardType: keyboardType,
            textCapitalization: capitalization,
            inputFormatters: formatters,
            decoration: buildInputDecoration(
              context,
              inputLabel: '',
              inputHint: '',
              backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
            ),
            validator:
                validators.isEmpty ? null : FormBuilderValidators.compose(validators),
          ),
        ],
      ),
    );
  }

  Widget _label(String text, {bool required = false}) {
    return Text.rich(
      TextSpan(
        text: text,
        style: const TextStyle(
            fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy),
        children: [
          if (required)
            const TextSpan(
                text: ' *', style: TextStyle(color: AppColors.required)),
        ],
      ),
    );
  }
}