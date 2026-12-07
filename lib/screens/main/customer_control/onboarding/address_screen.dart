import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/personal_details.dart';
import 'data.dart';
class AddressScreenUI extends StatefulWidget {
  const AddressScreenUI({super.key});

  @override
  State<AddressScreenUI> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreenUI> {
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
            onChanged: (v) => assign(v), // no setState needed
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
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
            onChanged: (v) => assign(v), // no setState needed
          ),
        _twoCol(
          _dropdown(
            label: 'Country of residence',
            required: true,
            value: _country,
            items: ["Uganda","Kenya"],//kLocations.keys.toList(),
            hint: 'Select country',
            onChanged: (v) => setState(() {
             /* _country = v;
              _county = _town = _ward = null;
              _saved = false;*/
            }),
          ),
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
          )
        ),
        /*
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
        */
        _label('Address Line 1', required: true),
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
        /*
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
        ),*/
        const SizedBox(height: 22),

        _label('Address Line 2', required: false),
        //_helper('As used in official correspondence'),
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
        const SizedBox(height: 18),
        /*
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
        */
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