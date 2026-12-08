import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/data.dart';

Widget FormDropdown<T extends Object>(
  String name,
  String label,
  String hint,
  List<T> items, {
  required String Function(T item) codeOf,  
  bool required = true,
  String? initialValue,                      
  ValueChanged<String?>? onChanged,          
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: FormBuilderField<String>(
      name: name,
      initialValue: initialValue,
      onChanged: onChanged,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (v) =>
          (required && (v == null || v.isEmpty)) ? 'Required' : null,
      builder: (field) {
        
        T? selected;
        for (final i in items) {
          if (codeOf(i) == field.value) selected = i;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label(label, required: required),
            const SizedBox(height: 8),
            CustomDropdown<T>(
              key: ValueKey('$name-${items.length}'),
              hintText: items.isEmpty ? 'No options available' : hint,
              items: items,
              initialItem: selected,
              enabled: items.isNotEmpty,
              decoration: CustomDropdownDecoration(
                closedBorder: Border.all(
                  color: field.hasError
                      ? Theme.of(field.context).colorScheme.error
                      : const Color.fromRGBO(0, 0, 235, 0.11),
                  width: 1.0,
                ),
                closedBorderRadius: BorderRadius.circular(8.0),
                headerStyle: const TextStyle(fontWeight: FontWeight.normal),
              ),
              onChanged: (v) =>
                  field.didChange(v == null ? null : codeOf(v)),
            ),
            if (field.errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(
                  field.errorText!,
                  style: TextStyle(
                    color: Theme.of(field.context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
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