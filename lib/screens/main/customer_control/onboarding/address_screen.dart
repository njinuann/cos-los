import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'dart:convert';

import 'data.dart';
import '../../../../helpers/cool_widgets.dart';
import 'package:http/http.dart' as http;

// ───────────── model ─────────────
class DropdownItem {
  final String code;
  final String name;
  const DropdownItem({required this.code, required this.name});

  // Adjust the keys to match your API response.
  factory DropdownItem.fromJson(Map<String, dynamic> j) => DropdownItem(
    code: j['code'].toString(),
    name: j['name'].toString(),
  );

  // CustomDropdown displays toString() by default.
  @override
  String toString() => name;

  @override
  bool operator ==(Object other) => other is DropdownItem && other.code == code;

  @override
  int get hashCode => code.hashCode;
}

class Dropdowns {
  final List<DropdownItem> titles;
  final List<DropdownItem> categories;
  final List<DropdownItem> customerTypes;
  final List<DropdownItem> maritalStatuses;
  final List<DropdownItem> genders;

  const Dropdowns({
    required this.titles,
    required this.categories,
    required this.customerTypes,
    required this.maritalStatuses,
    required this.genders,
  });

  static List<DropdownItem> _list(dynamic raw) => (raw as List)
      .map((e) => DropdownItem.fromJson(e as Map<String, dynamic>))
      .toList();

  // Adjust the keys to match your API response.
  factory Dropdowns.fromJson(Map<String, dynamic> j) => Dropdowns(
    titles: _list(j['titles']),
    categories: _list(j['categories']),
    customerTypes: _list(j['customerTypes']),
    maritalStatuses: _list(j['maritalStatuses']),
    genders: _list(j['genders']),
  );
}

// ───────────── service ─────────────
class DropdownService {
  static const _url = 'http://10.0.2.2:8080/los/api/v1/dropdowns/addressDetails';
  //static const _xurl = 'http://10.0.2.2:8080/los/api/v1/dropdowns?category=personalDetails';
  static Future<Dropdowns> fetch() async {
    final res = await http
        .get(Uri.parse(_url))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('Failed to load Dropdowns ${Uri.parse(_url)} -- (${res.statusCode})');
    }
    return Dropdowns.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}

class AddressScreenUI extends StatefulWidget {
  const AddressScreenUI({super.key});

  @override
  State<AddressScreenUI> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreenUI> {
  final _formKey = GlobalKey<FormState>();
  late Future<Dropdowns> _Dropdowns;
  String? _country, _county, _town, _ward, _branch;
  final _postalCode = TextEditingController();
  final _postalAddress = TextEditingController();
  final _physicalAddress = TextEditingController();
   void _retry() => setState(() => _Dropdowns = DropdownService.fetch());

  bool _saved = true;

  DropdownItem? _title, _category, _customerType, _marital, _gender;

   @override
  void initState() {
    super.initState();
    _Dropdowns = DropdownService.fetch();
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

  Widget _DropdownDropdown(
    String label,
    String hint,
    List<DropdownItem> items,
    DropdownItem? selected,
    void Function(DropdownItem?) assign, {
    bool required = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          coolLabel(label, required: required),
          const SizedBox(height: 8),
          CustomDropdown<DropdownItem>(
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

  Widget _form(BuildContext context, Dropdowns l) {
    return FormBuilder(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //const SizedBox(height: 24),
          _DropdownDropdown('Country of Residence', 'Select Country', l.titles, _title,
              (v) => _title = v),
          _DropdownDropdown('Cities', 'Select City',
              l.categories, _category, (v) => _category = v),
         /* _DropdownDropdown('Customer Type Id', 'Select Customer Type',
              l.customerTypes, _customerType, (v) => _customerType = v),
          _DropdownDropdown('Marital Status', 'Select Marital Status',
              l.maritalStatuses, _marital, (v) => _marital = v),
          _DropdownDropdown('Customer Gender', 'Select Customer Gender',
              l.genders, _gender, (v) => _gender = v),*/
          textField(context,'Address 1', 'address_1'),
        textField(context,'Address 2', 'address_2', required: false),
         // _textField(context,'Surname', 'surname'),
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
       FutureBuilder<Dropdowns>(
      future: _Dropdowns,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError || !snap.hasData) {
          return errorView(snap.error,_retry);
        }
        return _form(context,snap.data!);
      },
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
        coolLabel(label, required: required),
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