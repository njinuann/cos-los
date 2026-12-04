import 'package:flutter/material.dart';

void main() => runApp(const FortuneApp());

// ───────────────────────── Theme ─────────────────────────
class AppColors {
  static const navy = Color(0xFF14286B); // header / primary button
  static const blue = Color(0xFF1E6FD9); // accent / step header
  static const blueLight = Color(0xFFEAF2FF);
  static const border = Color(0xFFD5DCE8);
  static const bg = Color(0xFFF6F8FC);
  static const textMuted = Color(0xFF6B7A90);
  static const required = Color(0xFFE53935);
}

class FortuneApp extends StatelessWidget {
  const FortuneApp({super.key});

  @override
  Widget build(BuildContext context) {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: AppColors.border),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fortune SACCO',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
          primary: AppColors.navy,
          secondary: AppColors.blue,
        ),
        scaffoldBackgroundColor: AppColors.bg,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
          border: inputBorder,
          enabledBorder: inputBorder,
          disabledBorder: inputBorder.copyWith(
            borderSide: BorderSide(color: AppColors.border.withOpacity(.6)),
          ),
          focusedBorder: inputBorder.copyWith(
            borderSide: const BorderSide(color: AppColors.blue, width: 1.6),
          ),
          errorBorder: inputBorder.copyWith(
            borderSide: const BorderSide(color: AppColors.required),
          ),
          focusedErrorBorder: inputBorder.copyWith(
            borderSide: const BorderSide(color: AppColors.required, width: 1.6),
          ),
        ),
      ),
      home: const AddressScreen(),
    );
  }
}

// ───────────────────────── Sample data ─────────────────────────
// Country -> County -> Town -> Wards
const Map<String, Map<String, Map<String, List<String>>>> kLocations = {
  'Uganda': {
    'Kampala': {
      'Kampala Central': ['Nakasero', 'Kololo', 'Old Kampala'],
      'Makindye': ['Kibuye', 'Nsambya'],
    },
    'Wakiso': {
      'Entebbe': ['Kitoro', 'Katabi'],
      'Kira': ['Kireka', 'Bweyogerere'],
    },
  },
  'Kenya': {
    'Nairobi': {
      'Nairobi CBD': ['Central', 'Kilimani'],
      'Westlands': ['Parklands', 'Kangemi'],
    },
    'Kiambu': {
      'Thika': ['Township', 'Gatuanyaga'],
      'Ruiru': ['Biashara', 'Gitothua'],
    },
  },
};

const List<String> kBranches = [
  'Head Office',
  'Kampala Branch',
  'Nairobi Branch',
  'Thika Branch',
  'Entebbe Branch',
];

// ───────────────────────── Screen ─────────────────────────
class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _country, _county, _town, _ward, _branch;
  final _postalCode = TextEditingController();
  final _postalAddress = TextEditingController();
  final _physicalAddress = TextEditingController();

  bool _saved = true;

  List<String> get _counties =>
      _country == null ? [] : kLocations[_country]!.keys.toList();
  List<String> get _towns => _county == null
      ? []
      : kLocations[_country]![_county]!.keys.toList();
  List<String> get _wards => _town == null
      ? []
      : kLocations[_country]![_county]![_town]!;

  String get _selectedLocation {
    final parts = [_ward, _town, _county, _country].whereType<String>();
    return parts.isEmpty ? 'Select your location above' : parts.join(', ');
  }

  @override
  void dispose() {
    _postalCode.dispose();
    _postalAddress.dispose();
    _physicalAddress.dispose();
    super.dispose();
  }

  void _markDirty() {
    if (_saved) setState(() => _saved = false);
  }

  void _saveDraft() {
    setState(() => _saved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Draft saved')),
    );
  }

  void _continue() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Address saved. Continuing to step 5…')),
      );
    }
  }

  // ───────────── build ─────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navy.withOpacity(.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildStepHeader(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                      child: Form(key: _formKey, child: _buildFields()),
                    ),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.navy,
      foregroundColor: Colors.white,
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.savings_outlined,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          const Text('fortune',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20)),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 14),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white38),
          ),
          child: const Text('Ref: FNS-813872',
              style: TextStyle(fontSize: 11, fontFamily: 'monospace')),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white38),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Home / Start over',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildStepHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.blue, Color(0xFF2E8BFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('STEP 4 OF 11 — WHERE YOU LIVE',
              style: TextStyle(
                  color: Colors.white.withOpacity(.8),
                  fontSize: 11,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text('Address',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          const _StepDots(current: 4, total: 11),
        ],
      ),
    );
  }

  Widget _buildFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.location_on_outlined, size: 18, color: AppColors.navy),
            SizedBox(width: 6),
            Text('RESIDENTIAL LOCATION',
                style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .6)),
          ],
        ),
        const Divider(height: 24, color: AppColors.blueLight, thickness: 1.5),

        _twoCol(
          _dropdown(
            label: 'Country of residence',
            required: true,
            value: _country,
            items: kLocations.keys.toList(),
            hint: 'Select country',
            onChanged: (v) => setState(() {
              _country = v;
              _county = _town = _ward = null;
              _saved = false;
            }),
          ),
          _dropdown(
            label: 'County / Region',
            required: true,
            helper: 'County is filtered by the selected country',
            value: _county,
            items: _counties,
            hint: 'Select county',
            onChanged: (v) => setState(() {
              _county = v;
              _town = _ward = null;
              _saved = false;
            }),
          ),
        ),
        _twoCol(
          _dropdown(
            label: 'Town / City',
            required: true,
            helper: 'Town / city is filtered by the selected county',
            value: _town,
            items: _towns,
            hint: 'Select town / city',
            onChanged: (v) => setState(() {
              _town = v;
              _ward = null;
              _saved = false;
            }),
          ),
          _dropdown(
            label: 'District / Ward',
            optional: true,
            helper: 'Optional; filtered by the selected town / city',
            value: _ward,
            items: _wards,
            hint: 'Select district / ward',
            validate: false,
            onChanged: (v) => setState(() {
              _ward = v;
              _saved = false;
            }),
          ),
        ),

        _label('Postal code', optional: true),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: TextFormField(
            controller: _postalCode,
            keyboardType: TextInputType.number,
            onChanged: (_) => _markDirty(),
            decoration: const InputDecoration(hintText: 'e.g. 00100'),
          ),
        ),
        const SizedBox(height: 10),
        Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
            children: [
              const TextSpan(text: 'Selected location: '),
              TextSpan(
                text: _selectedLocation,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: AppColors.navy),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        _label('Postal address', required: true),
        _helper('As used in official correspondence'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _postalAddress,
          onChanged: (_) => _markDirty(),
          decoration:
              const InputDecoration(hintText: 'e.g. P.O. Box 12345-00100 Nairobi'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Postal address is required' : null,
        ),
        const SizedBox(height: 18),

        _label('Physical / residential address', required: true),
        const SizedBox(height: 8),
        TextFormField(
          controller: _physicalAddress,
          onChanged: (_) => _markDirty(),
          maxLines: 3,
          decoration:
              const InputDecoration(hintText: 'Building, road, estate'),
          validator: (v) => (v == null || v.trim().isEmpty)
              ? 'Physical address is required'
              : null,
        ),
        const SizedBox(height: 18),

        _label('Nearest Fortune SACCO branch', required: true),
        _helper('Select the branch most convenient to you'),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _branch,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textMuted),
          decoration: const InputDecoration(hintText: 'Select...'),
          items: kBranches
              .map((b) => DropdownMenuItem(value: b, child: Text(b)))
              .toList(),
          onChanged: (v) => setState(() {
            _branch = v;
            _saved = false;
          }),
          validator: (v) => v == null ? 'Please select a branch' : null,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      decoration: const BoxDecoration(
        color: Color(0xFFF4F7FC),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 12,
        spacing: 12,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: _saveDraft,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textMuted,
                  side: const BorderSide(color: AppColors.border),
                  backgroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Save draft',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 12),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _saved ? 1 : 0.4,
                child: Text(
                  _saved ? 'Saved ✓' : 'Unsaved',
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blue),
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: () => Navigator.maybePop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.navy,
                  side: const BorderSide(color: AppColors.border),
                  backgroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('← Back',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 12),
              FilledButton(
                onPressed: _continue,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Continue →',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────── helpers ─────────────
  Widget _twoCol(Widget a, Widget b) {
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth > 560;
      final children = wide
          ? [
              Expanded(child: a),
              const SizedBox(width: 16),
              Expanded(child: b),
            ]
          : [a, const SizedBox(height: 16), b];
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: wide
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: children)
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      );
    });
  }

  Widget _label(String text, {bool required = false, bool optional = false}) {
    return Text.rich(
      TextSpan(
        text: text,
        style: const TextStyle(
            fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy),
        children: [
          if (required)
            const TextSpan(
                text: ' *', style: TextStyle(color: AppColors.required)),
          if (optional)
            const TextSpan(
                text: '  (optional)',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textMuted)),
        ],
      ),
    );
  }

  Widget _helper(String text) => Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(text,
            style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
      );

  Widget _dropdown({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? helper,
    bool required = false,
    bool optional = false,
    bool validate = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label, required: required, optional: optional),
        if (helper != null) _helper(helper),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          key: ValueKey('$label-${items.length}-$value'),
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textMuted),
          decoration: InputDecoration(hintText: hint),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: items.isEmpty ? null : onChanged,
          validator: (v) =>
              (validate && required && v == null) ? 'Required' : null,
        ),
      ],
    );
  }
}

// ───────────────────────── Step circles ─────────────────────────
/// Circle-point progress indicator.
/// Completed steps: solid white with a check. Current: white ring with number.
/// Upcoming: faint outlined circle. Connectors fill as steps complete.
class _StepDots extends StatelessWidget {
  final int current; // 1-based
  final int total;
  const _StepDots({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    const size = 20.0;
    final children = <Widget>[];

    for (var i = 1; i <= total; i++) {
      final done = i < current;
      final active = i == current;

      children.add(
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: active ? size + 6 : size,
          height: active ? size + 6 : size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done
                ? Colors.white
                : active
                    ? AppColors.navy
                    : Colors.transparent,
            border: Border.all(
              color: done || active ? Colors.white : Colors.white54,
              width: active ? 2.5 : 1.5,
            ),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.white.withOpacity(.35),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: done
              ? const Icon(Icons.check, size: 13, color: AppColors.blue)
              : active
                  ? Text('$i',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w800))
                  : null,
        ),
      );

      if (i < total) {
        children.add(
          Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              color: i < current ? Colors.white : Colors.white30,
            ),
          ),
        );
      }
    }

    return Row(children: children);
  }
}