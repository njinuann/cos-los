import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/network_helper.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/widget_helpers.dart';

import 'data.dart';
import '../../../../helpers/cool_widgets.dart';
import 'package:flutter_holo_date_picker/flutter_holo_date_picker.dart';

class Dropdowns {
  final List<LookupItem> idTypes;
  final List<LookupItem> idFormats;

  const Dropdowns({
    required this.idTypes,
    required this.idFormats,
  });

  static List<LookupItem> _list(dynamic raw) => (raw as List)
      .map((e) => LookupItem.fromJson(e as Map<String, dynamic>))
      .toList();

  // Adjust the keys to match your API response.
  factory Dropdowns.fromJson(Map<String, dynamic> j) => Dropdowns(
    idTypes: _list(j['idTypes']),
    idFormats: _list(j['idFormats']),
  );
}

class IdentificationScreenUI extends StatefulWidget {
  const IdentificationScreenUI({super.key});

  @override
  State<IdentificationScreenUI> createState() => IdentificationScreenState();
}

class IdentificationScreenState extends State<IdentificationScreenUI> implements StepFormState{

  @override
  final globalFormKey = GlobalKey<FormBuilderState>();

  final TextEditingController _issueDateController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();
  late Future<Dropdowns> _Dropdowns;
  String? _country, _county, _town, _ward, _branch;
  final _postalCode = TextEditingController();
  final _postalIdentification = TextEditingController();
  final _physicalIdentification = TextEditingController();
   void _retry() => setState(() => _Dropdowns = CustomDropdownService.fetch<Dropdowns>("identifications",(j) => Dropdowns.fromJson(j as Map<String, dynamic>)));

  bool _saved = true;

  String get _selectedLocation {
    final parts = [_ward, _town, _county, _country].whereType<String>();
    return parts.isEmpty ? 'Select your location above' : parts.join(', ');
  }

  LookupItem? _idTypes, _category, _customerType, _marital, _gender;
   DateTime? _selectedDate;

   @override
  void initState() {
    super.initState();
    _Dropdowns = CustomDropdownService.fetch<Dropdowns>("identifications",(j) => Dropdowns.fromJson(j as Map<String, dynamic>));
  }

  @override
  void dispose() {
    _postalCode.dispose();
    _postalIdentification.dispose();
    _physicalIdentification.dispose();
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
        const SnackBar(content: Text('Identification saved. Continuing to step 5…')),
      );
    }
  }

  Widget _DropdownDropdown(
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
          coolLabel(label, required: required),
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

  Widget _form(BuildContext context, Dropdowns l) {
    


    return FormBuilder(
      key:globalFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //const SizedBox(height: 24),
          _DropdownDropdown('Identification Type', 'Select Identification Type', l.idTypes, _idTypes,
              (v) => _idTypes = v),
          textField(context,'ID Number', 'id_no'),
          //const SizedBox(height: 24),
          coolLabel("Pick ID Issue Date"),
         formDate(globalFormKey, 'issueDate', 'Date'),
           
                
          /*TextFormField(
                  controller: _issueDateController,
                  readOnly: true, // Prevents keyboard from opening
                  style: TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    suffixIcon: Icon(Icons.calendar_today),
                    labelStyle: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 19)
                  ),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      
                      //barrierColor: Colors.black,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            datePickerTheme: DatePickerThemeData(
                              backgroundColor: Colors.indigo.shade50, // Popup background color
                              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                                if (states.contains(WidgetState.selected)) {
                                  return Colors.indigo; // Your selected date circle color
                                }
                                return null; // Default for unselected days
                              }),
                              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                                if (states.contains(WidgetState.selected)) {
                                  return const Color.fromARGB(255, 255, 0, 0); // Text color when today is selected
                                }
                                return Colors.indigo.shade900; // Text color when today is NOT selected
                              }),
                              headerBackgroundColor: Colors.indigo, // Top header background
                              headerForegroundColor: Colors.white,
                              confirmButtonStyle: TextButton.styleFrom(backgroundColor: Colors.indigo,
                              foregroundColor: Colors.white),
                              cancelButtonStyle: TextButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                              foregroundColor: Colors.white)
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (picked != null) {
                      setState(() {
                        // Formats as YYYY-MM-DD (same output as DateTimePicker)
                        print("Date Controller: ${picked.toIso8601String()}");
                        _issueDateController.text = picked.toIso8601String().split('T').first;
                      });
                    }
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please select a date';
                    }
                    return null;
                  },
                  onSaved: (val) => debugPrint(val),
                )*/
          const SizedBox(height: 24),
          coolLabel("Pick ID Expiry Date"),
          formDate(globalFormKey, 'expiryDate', 'Expiry date', required: false),
          /*TextFormField(
                  controller: _expiryDateController,
                  readOnly: true, // Prevents keyboard from opening
                  style: TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Date',
                    suffixIcon: Icon(Icons.calendar_today),
                    labelStyle: TextStyle(color: const Color.fromARGB(255, 0, 0, 0), fontSize: 19)
                  ),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      
                      //barrierColor: Colors.black,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            datePickerTheme: DatePickerThemeData(
                              backgroundColor: Colors.indigo.shade50, // Popup background color
                              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                                if (states.contains(WidgetState.selected)) {
                                  return Colors.indigo; // Your selected date circle color
                                }
                                return null; // Default for unselected days
                              }),
                              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                                if (states.contains(WidgetState.selected)) {
                                  return const Color.fromARGB(255, 255, 0, 0); // Text color when today is selected
                                }
                                return Colors.indigo.shade900; // Text color when today is NOT selected
                              }),
                              headerBackgroundColor: Colors.indigo, // Top header background
                              headerForegroundColor: Colors.white,
                              confirmButtonStyle: TextButton.styleFrom(backgroundColor: Colors.indigo,
                              foregroundColor: Colors.white),
                              cancelButtonStyle: TextButton.styleFrom(backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                              foregroundColor: Colors.white)
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (picked != null) {
                      setState(() {
                        // Formats as YYYY-MM-DD (same output as DateTimePicker)
                        print("Date Controller: ${picked.toIso8601String()}");
                        _expiryDateController.text = picked.toIso8601String().split('T').first;
                      });
                    }
                  },
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please select a date';
                    }
                    return null;
                  },
                  onSaved: (val) => debugPrint(val),
                ),*/
         // _textField(context,'Surname', 'surname'),'
         formImage(context, 'Identification Front', 'Identification Front'),
         const SizedBox(height: 24),
         formImage(context, 'Identification Back', 'Identification Back'),
         const SizedBox(height: 24),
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
            Icon(Icons.home_work_sharp, size: 18, color: AppColors.navy),
            SizedBox(width: 6),
            Text('Identification Information',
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