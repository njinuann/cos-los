import 'dart:convert';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:http/http.dart' as http;
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import '../../../../helpers/cool_widgets.dart';

import 'data.dart'; // AppColors

// ───────────── model ─────────────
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

class Lookups {
  final List<LookupItem> titles;
  final List<LookupItem> categories;
  final List<LookupItem> customerTypes;
  final List<LookupItem> maritalStatuses;
  final List<LookupItem> genders;

  const Lookups({
    required this.titles,
    required this.categories,
    required this.customerTypes,
    required this.maritalStatuses,
    required this.genders,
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
        genders: _list(j['genders']),
      );
}

// ───────────── service ─────────────
class LookupService {
  static const _url = 'http://10.0.2.2:8080/los/api/v1/auth/lookups';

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

// ───────────── UI ─────────────
class ContactInfoUI extends StatefulWidget {
  const ContactInfoUI({super.key});

  @override
  State<ContactInfoUI> createState() => ContactInfoState();
}

class ContactInfoState extends State<ContactInfoUI> implements StepFormState{

  @override
  final globalFormKey = GlobalKey<FormBuilderState>();
  //final globalFormKey = GlobalKey<FormBuilderState>();
  late Future<Lookups> _lookups;

  // Selected dropdown values (send item.code to your backend).
  LookupItem? _title, _category, _customerType, _marital, _gender;

  @override
  void initState() {
    super.initState();
    _lookups = LookupService.fetch();
  }

  void _retry() => setState(() => _lookups = LookupService.fetch());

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.contact_phone, size: 18, color: AppColors.navy),
            SizedBox(width: 6),
            Text('Contact Information',
                style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .6)),
          ],
        ),
        const Divider(height: 24, color: AppColors.blueLight, thickness: 1.5),
    FormBuilder(
      key: globalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          textField(context,'Mobile Number', 'mobileNumber'),
          textField(context,'Email Address', 'email'),
        ],
      ),
    )
    ]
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
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }



}