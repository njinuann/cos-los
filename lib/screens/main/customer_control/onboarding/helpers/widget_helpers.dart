import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/data.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:image_picker/image_picker.dart';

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



Widget formImage(
  BuildContext context,
  String name,
  String label, {
  bool required = true,
  double height = 160,
}) {
  final picker = ImagePicker();

  Future<void> pick(FormFieldState<Uint8List> field, ImageSource src) async {
    final file = await picker.pickImage(
      source: src,
      imageQuality: 70,   // compress, so the payload and PDF stay small
      maxWidth: 1280,
    );
    if (file == null) return;
    field.didChange(await file.readAsBytes());
  }

  void chooseSource(FormFieldState<Uint8List> field) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(children: [
          ListTile(
            leading: const Icon(Icons.photo_camera),
            title: const Text('Take photo'),
            onTap: () { Navigator.pop(context); pick(field, ImageSource.camera); },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Choose from gallery'),
            onTap: () { Navigator.pop(context); pick(field, ImageSource.gallery); },
          ),
        ]),
      ),
    );
  }

  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: FormBuilderField<Uint8List>(
      name: name,
      validator: (v) => (required && v == null) ? 'Required' : null,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (field) {
        final bytes = field.value;
        final err = Theme.of(field.context).colorScheme.error;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label(label, required: required),   // your existing helper
            const SizedBox(height: 8),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => chooseSource(field),
              child: Container(
                height: height,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: field.hasError
                        ? err
                        : const Color.fromRGBO(0, 0, 235, 0.11),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: bytes == null
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.add_a_photo_outlined, size: 32),
                            SizedBox(height: 6),
                            Text('Tap to add'),
                          ],
                        ),
                      )
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.memory(bytes, fit: BoxFit.cover),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: IconButton.filled(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () => field.didChange(null),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            if (field.errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(field.errorText!,
                    style: TextStyle(color: err, fontSize: 12)),
              ),
          ],
        );
      },
    ),
  );
}

Widget datePickerThemeBuilder(BuildContext context, Widget? child) {
  return Theme(
    data: Theme.of(context).copyWith(
      datePickerTheme: DatePickerThemeData(
        backgroundColor: Colors.indigo.shade50,
        dayForegroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.indigo;
          return null;
        }),
        todayForegroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const Color.fromARGB(255, 255, 0, 0);
          }
          return Colors.indigo.shade900;
        }),
        headerBackgroundColor: Colors.indigo,
        headerForegroundColor: Colors.white,
        confirmButtonStyle: TextButton.styleFrom(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          foregroundColor: Colors.white,
        ),
      ),
    ),
    child: child!,
  );
}

Widget formDate(
  GlobalKey<FormBuilderState> formKey,
  String name,
  String label, {
  bool required = true,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: FormBuilderField<DateTime>(
      name: name,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (v) => (required && v == null) ? 'Please select a date' : null,
      builder: (field) {
        final text = field.value == null
            ? ''
            : field.value!.toIso8601String().split('T').first;

        return TextFormField(
          // key forces the displayed text to refresh on patchValue/reset
          key: ValueKey('$name-$text'),
          initialValue: text,
          readOnly: true,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: label,
            errorText: field.errorText,
            suffixIcon: const Icon(Icons.calendar_today),
            labelStyle: const TextStyle(color: Colors.black, fontSize: 19),
          ),
          onTap: () async {
            final picked = await showDatePicker(
              context: field.context,
              initialDate: field.value ?? DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
              builder: datePickerThemeBuilder,   // same colors everywhere
            );
            if (picked != null) field.didChange(picked);
          },
        );
      },
    ),
  );
}