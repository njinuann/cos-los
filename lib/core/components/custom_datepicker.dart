import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';

class CustomDatePicker extends StatelessWidget {
  final String label;
  final String name; // Unique name for the field
  final DateTime? initialDate;
  final String? Function(DateTime?)? validator;
  final TextEditingController? controller; // Controller added
  final ValueChanged<DateTime?> onChanged;
  final bool isLastDateNow;

  const CustomDatePicker({
    Key? key,
    required this.label,
    required this.name,
    this.validator,
    this.controller,
    required this.onChanged,
    this.initialDate,
    this.isLastDateNow = true, // Controller passed as a parameter
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),

        SizedBox(height: 8),
        FormBuilderDateTimePicker(
          name: name,
          inputType: InputType.date,
          controller: controller,
          initialDate: initialDate ?? DateTime.now(),
          initialValue: initialDate,
          firstDate: DateTime(1900,1,1),
          lastDate: isLastDateNow ? DateTime.now() : null,
          // onSaved: (value) => {
          //   value = DateFormat('yyyy-MM-dd').format(value!) as DateTime?
          // },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 12,
            ),
            hintText: "Select Date",
            hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: AppTheme.buttonColor,
                width: 2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
          ),
          validator: validator,
          format: DateFormat('yyyy-MM-dd'),
          onChanged: onChanged,
        ),
        SizedBox(height: 16),
      ],
    );
  }
}
