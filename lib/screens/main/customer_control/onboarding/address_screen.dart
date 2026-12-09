import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/widget_helpers.dart';
import 'dart:convert';

import 'data.dart';
import '../../../../helpers/cool_widgets.dart';
import 'helpers/network_helper.dart';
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

//ValueNotifier<DropdownItem> citiesDropdown = ValueNotifier<DropdownItem>();
class Dropdowns {
  final List<DropdownItem> countries;
  final List<DropdownItem> cities;
  //final ValueNotifier<List<DropdownItem>> cities;
  const Dropdowns({
    required this.countries,
    required this.cities
  });

  static List<DropdownItem> _list(dynamic raw) => (raw as List)
      .map((e) => DropdownItem.fromJson(e as Map<String, dynamic>))
      .toList();

  // Adjust the keys to match your API response.
  factory Dropdowns.fromJson(Map<String, dynamic> j) => Dropdowns(
    countries: _list(j['countries']),
    cities: _list(j['cities']),
  );
}


class AddressScreenUI extends StatefulWidget {
  const AddressScreenUI({super.key});

  @override
  State<AddressScreenUI> createState() => AddressScreenState();
}

class AddressScreenState extends State<AddressScreenUI> implements StepFormState{

  @override
  //final globalFormKey = GlobalKey<FormState>();
  final globalFormKey = GlobalKey<FormBuilderState>();
  
  late Future<Dropdowns>? _Dropdowns;

  final _postalCode = TextEditingController();
  final _postalAddress = TextEditingController();
  final _physicalAddress = TextEditingController();
   void _retry() => setState(() => _Dropdowns = CustomDropdownService.fetch<Dropdowns>("addressDetails",(j) => Dropdowns.fromJson(j as Map<String, dynamic>)));

  bool _saved = true;

  DropdownItem? _country, _city;
  String? countryCode;
   @override
  void initState() {
    super.initState();
    _Dropdowns = CustomDropdownService.fetch("addressDetails",(j) => Dropdowns.fromJson(j as Map<String, dynamic>));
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
    if (globalFormKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Address saved. Continuing to step 5…')),
      );
    }
  }

  Widget _Dropdown(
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

  void _onCountryChanged(DropdownItem? v) {
    setState(() {
      _country = v;
      _city = null; // clear dependents

      _Dropdowns = v == null
          ? null
          : CustomDropdownService.fetch<Dropdowns>(
        'addressDetails',
            (j) => Dropdowns.fromJson(j as Map<String, dynamic>),
        query: {'country_code': v.code} // encoded for you
      );
    });
  }
  
  void onCountryChanged(String? v) {
    setState(() {
      countryCode = v;
      _city = null; // clear dependents

      _Dropdowns = v == null
          ? null
          : CustomDropdownService.fetch<Dropdowns>(
        'addressDetails',
            (j) => Dropdowns.fromJson(j as Map<String, dynamic>),
        query: {'country_code': v} // encoded for you
      );
    });
  }
  

  Widget _form(BuildContext context, Dropdowns l) {
    return FormBuilder(
      key: globalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //const SizedBox(height: 24),
          /*_Dropdown('Country of Residence', 'Select Country', l.countries, _country,
              (v)=>{ _country = v,
                if (v?.code != null){

                  _onCountryChanged(v)



                   }
                }

              ),
          _Dropdown('Cities', 'Select City',
              l.cities, _city, (v) => _city = v),*/
          FormDropdown<DropdownItem>("country", 'Country of Residence', 'Select Country', l.countries,initialValue: countryCode==null?"":countryCode, codeOf: (i)=>i.code
            ,onChanged:(value){
            
            print("changed value: ${value}");
            onCountryChanged(value);
           
          }),
          FormDropdown("cities", 'Cities', 'Select City', l.cities, codeOf: (i) => i.code),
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
        print("FORM DATA ${snap.data?.countries}");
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