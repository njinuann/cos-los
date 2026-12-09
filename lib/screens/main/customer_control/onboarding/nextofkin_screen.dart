
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/network_helper.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/widget_helpers.dart';

import 'data.dart'; // AppColors

// ───────────── models ─────────────
// Better moved to a shared dropdowns.dart so other screens don't redefine them.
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

class Dropdowns {
  final List<DropdownItem> relationships;

  const Dropdowns({required this.relationships});

  static List<DropdownItem> _list(dynamic raw) => (raw as List)
      .map((e) => DropdownItem.fromJson(e as Map<String, dynamic>))
      .toList();

  factory Dropdowns.fromJson(Map<String, dynamic> j) =>
      Dropdowns(relationships: _list(j['relationships']));
}

/// One next-of-kin card. Each entry creates its OWN form key (a GlobalKey can
/// only be used by one widget), so entries validate independently and keep
/// their text when another entry is removed.
class _KinEntry {
  final int id;
  final GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();
  _KinEntry(this.id);

  bool get hasData =>
      formKey.currentState?.instantValue.values
          .any((v) => v != null && v.toString().trim().isNotEmpty) ??
      false;
}

// ───────────── screen ─────────────
class NextOfKinUI extends StatefulWidget {
  const NextOfKinUI({super.key});

  @override
  State<NextOfKinUI> createState() => NextOfKinState();
}

class NextOfKinState extends State<NextOfKinUI> implements MultiEntryStep {
  static const _maxEntries = 5;

  late Future<Dropdowns> _dropdowns;
  final List<_KinEntry> _entries = [];
  int _nextId = 0;

  /// Compatibility with StepFormState: exposes the first entry's key.
  /// With several entries a single key can't represent the step, so the
  /// parent should call validateAndGetValues() instead of using this key.
  @override
  GlobalKey<FormBuilderState> get globalFormKey => _entries.first.formKey;

  @override
  void initState() {
    super.initState();
    _dropdowns = _fetch();
    _entries.add(_KinEntry(_nextId++)); // start with one entry
  }

  Future<Dropdowns> _fetch() => CustomDropdownService.fetch<Dropdowns>(
        'nextofkin',
        (j) => Dropdowns.fromJson(j as Map<String, dynamic>),
      );

  void _retry() => setState(() {
        _dropdowns = _fetch();
      });

  /// Every entry as it currently stands, with no validation (for Save draft).
  List<Map<String, dynamic>> getValues() => [
        for (final e in _entries)
          {...(e.formKey.currentState?.instantValue ?? {})},
      ];

  /// Call from the parent's Next/Submit button via a GlobalKey.
  /// Returns one map per next of kin, or null if any entry is invalid.
  /// The relationship is in each map under 'relationCode' (the FormDropdown's name).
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
            content: Text('You can add up to $_maxEntries next of kin')),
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
          content:
              const Text('The details entered for this person will be lost.'),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                  backgroundColor: AppColors.required,
                  foregroundColor: Colors.white
                ),
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel')),
            TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  foregroundColor: Colors.white
                ),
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
    return FutureBuilder<Dropdowns>(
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

  Widget _body(Dropdowns l) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        for (var i = 0; i < _entries.length; i++) _entryCard(_entries[i], i, l),
        OutlinedButton.icon(
          style: TextButton.styleFrom(
              backgroundColor: Colors.indigo, foregroundColor: Colors.white),
          onPressed: _add,
          icon: const Icon(Icons.person_add_alt_1_outlined),
          label: Text(
              'Add another next of kin (${_entries.length} of $_maxEntries)'),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _entryCard(_KinEntry entry, int index, Dropdowns l) {
    // KeyedSubtree ties each card's state to its entry, not its position,
    // so removing a middle card doesn't shift text into the wrong card.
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
                    style: TextButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                        foregroundColor: const Color.fromARGB(255, 0, 0, 0)),
                    tooltip: 'Remove',
                    icon: const Icon(Icons.delete_outline, color: Color.fromARGB(255, 0, 0, 0)),
                    onPressed: () => _remove(entry),
                  ),
              ],
            ),
            const Divider(
                height: 16, color: AppColors.blueLight, thickness: 1.5),
            const SizedBox(height: 8),
            _textField('First Name', 'firstName'),
            _textField('Middle Name', 'middleName', required: false),
            _textField('Last Name', 'lastName'),
            FormDropdown<DropdownItem>(
              'relationCode',
              'Relationship',
              'Select Next Of Kin Relationship',
              l.relationships,
              codeOf: (i) => i.code,
            ),
            const SizedBox(height: 20),
            _textField(
              'Phone Number',
              'phoneNo',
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
            const SizedBox(height: 12), // space before the next card
          ],
        ),
      ),
    );
  }

  // ───────────── helpers ─────────────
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