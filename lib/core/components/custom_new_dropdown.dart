import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';

class CustomNewDropdown<T> extends StatelessWidget {
  final String label;
  final List<DropdownItem<T>> items;
  final String name;
  final T? selectedValue;
  final ValueChanged<T?> onChanged;
  final String? Function(T?)? validator;
  final String? hintText;
  final bool isRequired;

  const CustomNewDropdown({
    Key? key,
    required this.label,
    required this.items,
    required this.onChanged,
    required this.name,
    this.selectedValue,
    this.validator,
    this.hintText,
    this.isRequired = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            if (isRequired)
              Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  '*',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 14,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 8),
        DropdownButtonFormField2<T>(
          isExpanded: true,
          value: selectedValue,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppTheme.wvWhite,
            contentPadding: EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 16
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(
                color: AppTheme.primaryColor,
                width: 2,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none,
            ),
          ),
          hint: Text(
            hintText ?? 'Select $label',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          items: items
              .map((item) => DropdownMenuItem<T>(
            value: item.value,
            child: Text(
              item.displayText ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
              ),
            ),
          ))
              .toList(),
          validator: validator,
          onChanged: onChanged,
          buttonStyleData: const ButtonStyleData(
            height: 52,
            padding: EdgeInsets.only(right: 8),
          ),
          iconStyleData: const IconStyleData(
            icon: Icon(
              Icons.arrow_drop_down,
              color: Colors.black45,
            ),
            iconSize: 24,
          ),
          dropdownStyleData: DropdownStyleData(
            maxHeight: 250,
            width: MediaQuery.of(context).size.width * 0.9,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          menuItemStyleData: const MenuItemStyleData(
            height: 48,
            padding: EdgeInsets.symmetric(horizontal: 16),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}

class DropdownItem<T> {
  final T? value;
  final String? displayText;

  const DropdownItem({
    required this.value,
    required this.displayText,
  });
}