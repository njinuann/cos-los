import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:provider/provider.dart';

import '../../providers/setting_provider.dart';
import '../themes/app_theme.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final String? hintText;
  final String? prefixText;
  final String name; // Unique name for the field
  final bool isPassword;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final Function(String?)? onChanged;
  final bool enabled;
  final String? initialValue;
  final int? maxLines;
  final int? maxLength;
  final Widget? suffixIcon;
  final String? suffixText;
  final VoidCallback? onSuffixIconTap;
  final bool isCurrency;
  final bool isIdCard;

  const CustomInputField({
    Key? key,
    required this.label,
    this.hintText,
    required this.name,
    this.isPassword = false,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.controller,
    this.onChanged,
    this.enabled = true, //default
    this.initialValue,
    this.maxLines, // Controller passed as a parameter
    this.maxLength,
    this.suffixIcon,
    this.suffixText,
    this.onSuffixIconTap,
    this.prefixText,
    this.isCurrency = false,
    this.isIdCard = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    // final configProvider = Provider.of<ConfigProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != '')
          Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14, // Adjusting font size to be responsive
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8),
            ],
          ),

        FormBuilderTextField(
          name: name,
          // textCapitalization: TextCapitalization.characters,
          maxLength: maxLength ?? (keyboardType == TextInputType.phone ? 9 : null),
          controller: controller, // Using controller in the field
          obscureText: isPassword && obscureText,
          keyboardType: keyboardType,
          style: TextStyle(fontSize: 14),
          // Making text size responsive
          decoration: InputDecoration(
            hintText: hintText,
            // prefixText: prefixText ?? (keyboardType == TextInputType.phone ? (configProvider.currentCountry['phoneCode'] ?? '+250') : null),
            // prefixText: keyboardType == TextInputType.phone ? (configProvider.currentCountry['phoneCode'] ?? '+254') : null,
            prefixStyle: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 14,),
            hintStyle: TextStyle(color: Colors.grey, fontSize: 12),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(
              vertical: 16, // Adjusting padding for better UX
              horizontal: 12,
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
            suffixIcon: isPassword ? suffixIcon : null,
            suffixText: suffixText,
          ),
          // autovalidateMode: AutovalidateMode.onUserInteraction,

          validator: validator, // Hook up the validator for validation
          onChanged: (value){
            if (onChanged != null) {
              // If it's a currency field, send the unformatted value
              if (isCurrency && value != null) {
                final unformattedValue = value.replaceAll(RegExp(r'[^\d.]'), '');

                final sanitizedValue = unformattedValue.replaceAll(RegExp(r'\.'), '×')
                    .replaceAll(RegExp(r'×.*'), '')
                    .replaceAll('×', '.') +
                    unformattedValue.substring(unformattedValue.indexOf('.') + 1);

                onChanged!(unformattedValue);
              } else if (isIdCard && value != null){
                // Remove hyphens before sending the value
                final unformattedValue = value.replaceAll(RegExp(r'[^\d]'), '');
                onChanged!(unformattedValue);
              } else {
                onChanged!(value);
              }
            }
          },
          initialValue: initialValue,
          enabled: enabled,
          maxLines: isPassword ? 1 : maxLines,
          inputFormatters: [
            if (isCurrency)...[
              CurrencyInputFormatter(),
              ] else if (isIdCard) ...[
                IdCardInputFormatter(),
              ] else
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s@.,_]')),
          ],


        ),
        SizedBox(height: 16),
      ],
    );
  }
}


class CurrencyInputFormatterInteger extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {

    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Remove all non-digit characters
    String newText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    // Format the number with commas
    if (newText.isNotEmpty) {
      final num number = num.parse(newText);
      newText = number.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
      );
    }

    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

class CurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // Handle backspace
    if (newValue.text.length < oldValue.text.length) {
      return newValue;
    }

    // Remove all non-digit and non-decimal characters
    String newText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');

    // Ensure only one decimal point
    if (newText.split('.').length > 2) {
      newText = newText.substring(0, newText.length - 1);
    }

    // Split into whole and decimal parts
    List<String> parts = newText.split('.');
    String wholePart = parts[0];
    String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    // Format the whole number part with commas
    if (wholePart.isNotEmpty) {
      // Remove leading zeros
      wholePart = wholePart.replaceAll(RegExp(r'^0+'), '');
      if (wholePart.isEmpty) wholePart = '0';

      // Add commas as thousand separators
      wholePart = wholePart.replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
      );
    }

    // Limit decimal places to 2
    if (decimalPart.length > 3) {
      decimalPart = decimalPart.substring(0, 3);
    }

    // Combine the formatted parts
    newText = '$wholePart$decimalPart';

    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}

class IdCardInputFormatter_modified extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // Allow only digits and limit to 8 characters
    final cleanedText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
    if (cleanedText.length > 16) return oldValue;

    // Add hyphen after 4 digits
    final formattedText = cleanedText.length > 4
        ? '${cleanedText.substring(0, 4)}-${cleanedText.substring(4)}'
        : cleanedText;

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class IdCardInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // Remove all non-digits
    final cleanedText = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

    // Insert hyphens after every 4 digits
    final buffer = StringBuffer();
    for (int i = 0; i < cleanedText.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write('-');
      buffer.write(cleanedText[i]);
    }

    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}
