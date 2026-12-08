import 'dart:convert';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:http/http.dart' as http;
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/address_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/network_helper.dart';


import 'data.dart'; // AppColors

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

// ───────────── UI ─────────────
class PersonalDetailsUI extends StatefulWidget {
  const PersonalDetailsUI({super.key});

  @override
  State<PersonalDetailsUI> createState() => PersonalDetailsState();
}

class PersonalDetailsState extends State<PersonalDetailsUI> implements StepFormState{



  @override
  final globalFormKey = GlobalKey<FormBuilderState>();


  late Future<Dropdowns> _Dropdowns;

  // Selected dropdown values (send item.code to your backend).
  DropdownItem? _title, _category, _customerType, _marital, _gender;

  @override
  void initState() {
    super.initState();
    _Dropdowns = CustomDropdownService.fetch<Dropdowns>("personalDetails",(j) => Dropdowns.fromJson(j as Map<String, dynamic>));
  }

  void _retry() => setState(() => _Dropdowns = CustomDropdownService.fetch<Dropdowns>("personalDetails",(j) => Dropdowns.fromJson(j as Map<String, dynamic>)));

  /// Call from the parent's "Next"/"Submit" button via a GlobalKey.
  Map<String, dynamic>? validateAndGetValues() {
    final ok = globalFormKey.currentState?.saveAndValidate() ?? false;
    if (!ok) return null;
    return {
      ...globalFormKey.currentState!.value,
      'title': _title?.code,
      'category': _category?.code,
      'customer_type': _customerType?.code,
      'marital_status': _marital?.code,
      'gender': _gender?.code,
    };
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Dropdowns>(
      future: _Dropdowns,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (snap.hasError || !snap.hasData) {
          return _errorView(snap.error);
        }
        return _form(snap.data!);
      },
    );
  }

  Widget _errorView(Object? error) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          const Icon(Icons.cloud_off, size: 40, color: AppColors.textMuted),
          const SizedBox(height: 12),
          const Text('Could not load form options.'),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _retry,
            icon: const Icon(Icons.refresh, color: Colors.black,),
            label: const Text('Retry',style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  Widget _form(Dropdowns l) {
    return FormBuilder(
      key: globalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          _DropdownDropdown('Title', 'Select Customer Title', l.titles, _title,
              (v) => _title = v),
          _DropdownDropdown('Customer Category', 'Select Customer Category',
              l.categories, _category, (v) => _category = v),
          _DropdownDropdown('Customer Type Id', 'Select Customer Type',
              l.customerTypes, _customerType, (v) => _customerType = v),
          _DropdownDropdown('Marital Status', 'Select Marital Status',
              l.maritalStatuses, _marital, (v) => _marital = v),
          _DropdownDropdown('Customer Gender', 'Select Customer Gender',
              l.genders, _gender, (v) => _gender = v),
          _textField('First Name', 'first_name'),
          _textField('Middle Name', 'middle_name', required: false),
          _textField('Surname', 'surname'),
        ],
      ),
    );
  }

  // ───────────── helpers ─────────────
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
          _label(label, required: required),
          const SizedBox(height: 8),
          CustomDropdown<DropdownItem>(
            key: globalFormKey,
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

  Widget _textField(String label, String name, {bool required = true}) {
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
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            decoration: buildInputDecoration(
              context,
              inputLabel: '',
              inputHint: '',
              backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
              borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
            ),
            validator: required
                ? FormBuilderValidators.required(
                    errorText: 'Please provide a value')
                : null,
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