import 'package:flutter/material.dart';
import 'data.dart';
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';

class PersonalDetailsUI extends StatefulWidget {
  const PersonalDetailsUI({super.key});

  @override
  State<PersonalDetailsUI> createState() => _PersonalDetailsState();
}

class _PersonalDetailsState extends State<PersonalDetailsUI> {
  final _formKey = GlobalKey<FormState>();
  String _title = "";
  List<String> titles = ['Mr','Sir'];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        //const Divider(height: 24, color: AppColors.blueLight, thickness: 1.5),
        const SizedBox(height: 24),
        /*DropdownButtonFormField<String>(
          value: _title,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textMuted),
          decoration: const InputDecoration(hintText: 'Select...'),
          items: titles
              .map((b) => DropdownMenuItem(value: b, child: Text(b)))
              .toList(),
          onChanged: (v) => setState(() {
            _title = v==null?"":v;
            
          }),
          validator: (v) => v == null ? 'Please select a branch' : null,
        )*/
         
         _label('Select Title', required: true),
        CustomDropdown(
                    hintText: 'Select Customer Title',
                    items: titles,
                    //controller: _searchCtrl,
                    decoration: CustomDropdownDecoration(
                      closedBorder: Border.all(
                        color: const Color.fromRGBO(0, 0, 235, 0.11),
                        width: 1.0,
                      ),
                      closedBorderRadius: BorderRadius.circular(8.0),
                      headerStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    /*validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select search by type";
                      }
                      return null;
                    },*/
                    onChanged: (value) {
                      setState(() {
                        
                      });
                    },
          ),//Titles
          const SizedBox(height: 20),
          _label('Customer Category', required: true),
          CustomDropdown(
                    hintText: 'Select Customer Category',
                    items: titles,
                    //controller: _searchCtrl,
                    decoration: CustomDropdownDecoration(
                      closedBorder: Border.all(
                        color: const Color.fromRGBO(0, 0, 235, 0.11),
                        width: 1.0,
                      ),
                      closedBorderRadius: BorderRadius.circular(8.0),
                      headerStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    /*validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select search by type";
                      }
                      return null;
                    },*/
                    onChanged: (value) {
                      setState(() {
                        
                      });
                    },
          ), //Category Code

          const SizedBox(height: 20),
          _label('Customer Type Id', required: true),
          CustomDropdown(
                    hintText: 'Select Customer Type Id',
                    items: titles,
                    //controller: _searchCtrl,
                    decoration: CustomDropdownDecoration(
                      closedBorder: Border.all(
                        color: const Color.fromRGBO(0, 0, 235, 0.11),
                        width: 1.0,
                      ),
                      closedBorderRadius: BorderRadius.circular(8.0),
                      headerStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    /*validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select search by type";
                      }
                      return null;
                    },*/
                    onChanged: (value) {
                      setState(() {
                        
                      });
                    },
          ),//Customer Type Id 

          const SizedBox(height: 20),
          _label('Marital Status', required: true),
          CustomDropdown(
                    hintText: 'Select Marital Status',
                    items: titles,
                    //controller: _searchCtrl,
                    decoration: CustomDropdownDecoration(
                      closedBorder: Border.all(
                        color: const Color.fromRGBO(0, 0, 235, 0.11),
                        width: 1.0,
                      ),
                      closedBorderRadius: BorderRadius.circular(8.0),
                      headerStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    /*validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select search by type";
                      }
                      return null;
                    },*/
                    onChanged: (value) {
                      setState(() {
                        
                      });
                    },
          ), //Marital status

          const SizedBox(height: 20),
          _label('Customer Gender', required: true),
          CustomDropdown(
                    hintText: 'Select Customer Gender',
                    items: titles,
                    //controller: _searchCtrl,
                    decoration: CustomDropdownDecoration(
                      closedBorder: Border.all(
                        color: const Color.fromRGBO(0, 0, 235, 0.11),
                        width: 1.0,
                      ),
                      closedBorderRadius: BorderRadius.circular(8.0),
                      headerStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    /*validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select search by type";
                      }
                      return null;
                    },*/
                    onChanged: (value) {
                      setState(() {
                        
                      });
                    },
          ), //Customer Gender
          const SizedBox(height: 20),
          _label('First Name', required: true),
          ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: FormBuilderTextField(
                    cursorColor: Colors.black,
                    name: 'FIRST NAME',
                    keyboardType: TextInputType.number,
                    decoration: buildInputDecoration(
                      context,
                      inputLabel: "",
                      inputHint: '',
                      backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
                      borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                    ),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                          errorText: "Please provide a value"),
                    ]),
                    //onChanged: _onSearchChanged ,
                  )),
          const SizedBox(height: 20),
          _label('Middle Name', required: false),
          ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: FormBuilderTextField(
                    cursorColor: Colors.black,
                    name: 'MIDDLE NAME',
                    keyboardType: TextInputType.number,
                    decoration: buildInputDecoration(
                      context,
                      inputLabel: "",
                      inputHint: '',
                      backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
                      borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                    ),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                          errorText: "Please provide a value"),
                    ]),
                    //onChanged: _onSearchChanged ,
          )),

          const SizedBox(height: 20),
          _label('Surname', required: true),
          ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),child: FormBuilderTextField(
                    cursorColor: Colors.black,
                    name: 'SURNAME',
                    keyboardType: TextInputType.number,
                    decoration: buildInputDecoration(
                      context,
                      inputLabel: "",
                      inputHint: '',
                      backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
                      borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                    ),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                          errorText: "Please provide a value"),
                    ]),
                    //onChanged: _onSearchChanged ,
          )),
      ],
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