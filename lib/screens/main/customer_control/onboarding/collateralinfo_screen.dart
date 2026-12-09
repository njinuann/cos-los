import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/network_helper.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/widget_helpers.dart';
import 'package:http/http.dart' as http;
import 'data.dart'; // AppColors

// ───────────── models ─────────────
// DropdownItem is also defined in the next of kin file. Move it to one shared
// file and import it in both so the name isn't declared twice.
class DropdownItem {
  final String code;
  final String name;
  const DropdownItem({required this.code, required this.name});

  factory DropdownItem.fromJson(Map<String, dynamic> j) => DropdownItem(
        code: j['code'].toString(),
        name: j['name'].toString(),
      );

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) => other is DropdownItem && other.code == code;

  @override
  int get hashCode => code.hashCode;
}


class CollateralDropdowns {
  final List<DropdownItem> collateralTypeCode;
  final List<DropdownItem> collateralCurrency;

  const CollateralDropdowns({
    required this.collateralTypeCode,
    required this.collateralCurrency,
  });

  static List<DropdownItem> _list(dynamic raw) => (raw as List)
      .map((e) => DropdownItem.fromJson(e as Map<String, dynamic>))
      .toList();

  // Adjust the keys to match your API response.
  factory CollateralDropdowns.fromJson(Map<String, dynamic> j) =>
      CollateralDropdowns(
        collateralTypeCode: _list(j['collateralType']),
        collateralCurrency: _list(j['collateralCurrency']),
      );
}

/// One collateral card. Each entry creates its OWN form key.
class _CollateralEntry {
  final int id;
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  _CollateralEntry(this.id);

  bool get hasData =>
      formKey.currentState?.instantValue.values
          .any((v) => v != null && v.toString().trim().isNotEmpty) ??
      false;
}

// ───────────── screen ─────────────
class CollateralInfoUI extends StatefulWidget {
  const CollateralInfoUI({super.key});

  @override
  State<CollateralInfoUI> createState() => CollateralInfoState();
}

class CollateralInfoState extends State<CollateralInfoUI>
    implements StepFormState, MultiEntryStep {
  static const _maxEntries = 5;
  String? collateralTypeCode;
  late Future<CollateralDropdowns> _dropdowns;
  final List<_CollateralEntry> _entries = [];
  int _nextId = 0;
  String? collateralCurrency = "0%";

  /// Compatibility with StepFormState: exposes the first entry's key only.
  /// For all entries use getValues() / validateAndGetValues().
  @override
  GlobalKey<FormBuilderState> get globalFormKey => _entries.first.formKey;

  @override
  void initState() {
    super.initState();
    _dropdowns = _fetch();
    _entries.add(_CollateralEntry(_nextId++)); // start with one entry
  }

  Future<CollateralDropdowns> _fetch() =>
      CustomDropdownService.fetch<CollateralDropdowns>(
        'collateral',
        (j) => CollateralDropdowns.fromJson(j as Map<String, dynamic>),
      );

  void _retry() => setState(() {
        _dropdowns = _fetch();
      });

  /// Every entry as it currently stands, with no validation (for Save draft).
  /// Values are the raw typed text; numbers are converted only on save.
  @override
  List<Map<String, dynamic>> getValues() => [
        for (final e in _entries)
          {...(e.formKey.currentState?.instantValue ?? {})},
      ];

  /// Call from the parent's Next/Submit button via a GlobalKey.
  /// Returns one map per collateral, or null if any entry is invalid.
  List<Map<String, dynamic>>? validateAndGetValues() {
    final result = <Map<String, dynamic>>[];
    _CollateralEntry? firstInvalid;

    // Validate every entry (no early exit) so all errors show at once.
    for (final e in _entries) {
      final ok = e.formKey.currentState?.saveAndValidate() ?? false;
      if (!ok) {
        firstInvalid ??= e;
        continue;
      }
      result.add({...e.formKey.currentState!.value});
    }

    if (firstInvalid != null) {
      final ctx = firstInvalid.formKey.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(ctx,
            duration: const Duration(milliseconds: 300), alignment: 0.05);
      }
      return null;
    }
    return result;
  }

  // ───────────── add / remove ─────────────
  void _add() {
    if (_entries.length >= _maxEntries) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('You can add up to $_maxEntries collateral items')),
      );
      return;
    }
    setState(() => _entries.add(_CollateralEntry(_nextId++)));
  }

  Future<void> _remove(_CollateralEntry entry) async {
    if (_entries.length <= 1) return;
    if (entry.hasData) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Remove collateral?'),
          content: const Text('The details entered for this collateral will be lost.'),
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
    return FutureBuilder<CollateralDropdowns>(
      future: _dropdowns,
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

  Widget _body(CollateralDropdowns l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        for (var i = 0; i < _entries.length; i++) _entryCard(_entries[i], i, l),
        OutlinedButton.icon(
          style: TextButton.styleFrom(
              backgroundColor: Colors.indigo, foregroundColor: Colors.white),
          onPressed: _add,
          icon: const Icon(Icons.add_box_outlined),
          label: Text(
              'Add another collateral (${_entries.length} of $_maxEntries)'),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _entryCard(_CollateralEntry entry, int index, CollateralDropdowns l) {
    // KeyedSubtree ties each card's state to its entry, not its position.
    return KeyedSubtree(
      key: ValueKey(entry.id),
      child: FormBuilder(
        key: entry.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'COLLATERAL ${index + 1}',
                    style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: .6),
                  ),
                ),
                if (_entries.length > 1)
                  IconButton(
                    style: TextButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                        foregroundColor: Colors.white),
                    tooltip: 'Remove',
                    icon: const Icon(Icons.delete_outline, color: Colors.white),
                    onPressed: () => _remove(entry),
                  ),
              ],
            ),
            const Divider(
                height: 16, color: AppColors.blueLight, thickness: 1.5),
            const SizedBox(height: 8),

            FormDropdown<DropdownItem>(
              'collateralTypeCode',
              'Collateral Type',
              'Select Collateral Type',
              l.collateralTypeCode,
              initialValue: collateralTypeCode,
              codeOf: (i) => i.code,
              onChanged: (value){
                collateralTypeCode = value;
                //http://127.0.0.1:8080/los/api/v1/dropdowns/collaterals?collateralType=UGX5
                http.Client().get(Uri.parse("http://10.0.2.2:8080/los/api/v1/dropdowns/collaterals?type=${collateralTypeCode}")).then((ccyReply){
                  Map<String, dynamic> lendingPercentageJson = jsonDecode(ccyReply.body) as Map<String, dynamic>;
                  print(lendingPercentageJson);
                  setState(() {
                    collateralCurrency = lendingPercentageJson["lendingPercentage"];
                    entry.formKey.currentState?.patchValue({'lendingPercentage': collateralCurrency});
                  });
                  
                });
              },
            ),
            const SizedBox(height: 20),

            _textField(
              'Collateral Description',
              'collateralDesc',
              keyboardType: TextInputType.multiline,
              capitalization: TextCapitalization.sentences,
            ),
            _textField(
              'Collateral Reference Number',
              'collateralRef',
              keyboardType: TextInputType.text,
              capitalization: TextCapitalization.characters,
              
            ),

            // Was named 'collateralRef', clashing with the text field above.
            FormDropdown<DropdownItem>(
              'collateralCurrency',
              'Collateral Currency',
              'Select Collateral Currency',
              l.collateralCurrency,
              codeOf: (i) => i.code,
            ),
            const SizedBox(height: 20),

            _textField(
              'Market Value',
              'marketValue',
              numeric: true,
              extraValidators: [_number(min: 0)],
            ),
            _textField(
              'Forced Value',
              'forceValue',
              required: false,
              numeric: true,
              extraValidators: [_number(min: 0)],
            ),
            _textField(
              'Lending Percentage',
              'lendingPercentage',
              //numeric: true,
              readOnly: true,
              initialValue: collateralCurrency,
              //extraValidators: [_number(min: 0, max: 100)],
            ),
            const SizedBox(height: 12), // space before the next card
          ],
        ),
      ),
    );
  }

  // ───────────── helpers ─────────────
  /// Number validator without depending on the validators package version.
  /// Empty is allowed (use `required` for that).
  FormFieldValidator<String> _number({num? min, num? max}) {
    return (v) {
      if (v == null || v.trim().isEmpty) return null;
      final n = num.tryParse(v.trim());
      if (n == null) return 'Enter a valid number';
      if (min != null && n < min) return 'Must be at least $min';
      if (max != null && n > max) return 'Must be at most $max';
      return null;
    };
  }

  Widget _textField(
    String label,
    String name, {
    bool required = true,
    bool numeric = false,
    TextInputType keyboardType = TextInputType.name,
    TextCapitalization capitalization = TextCapitalization.words,
    List<TextInputFormatter>? formatters,
    List<FormFieldValidator<String>> extraValidators = const [],
    bool readOnly = false,
    String? initialValue =""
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
            readOnly: readOnly,
          
            initialValue: initialValue,
            cursorColor: Colors.black,
            keyboardType: numeric
                ? const TextInputType.numberWithOptions(decimal: true)
                : keyboardType,
            textCapitalization: numeric ? TextCapitalization.none : capitalization,
            // Digits with up to 2 decimals.
            inputFormatters: numeric
                ? [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))]
                : formatters,
            // On save, numeric fields come out as numbers (null if empty).
            valueTransformer: numeric
                ? (v) => (v == null || v.trim().isEmpty) ? null : num.tryParse(v)
                : null,
            decoration: buildInputDecoration(
              context,
              inputLabel: '',
              inputHint: '',
              backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
            ),
            validator: validators.isEmpty
                ? null
                : FormBuilderValidators.compose(validators),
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