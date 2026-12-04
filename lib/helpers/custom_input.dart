import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import 'build_input_decoration.dart';

class CustomInput extends StatefulWidget {
  final TextEditingController? controller;
  final bool isNumber;
  final String inputHint;
  final FormFieldValidator<String>? validator;
  final void Function(String value)? onChanged;
  final FloatingLabelBehavior floatingLabelBehavior;
  final bool autofocus;

  /// Icon before the input hint
  final Icon? prefixIcon;
  final bool isPassword;
  final Color? inputHintColor;
  final TextInputAction textInputAction;
  final int minLines;
  final EdgeInsets contentPadding;

  final String name;
  final List<TextInputFormatter>? inputFormatters;

  const CustomInput(
      {Key? key,
      this.controller,
      this.isNumber = false,
      required this.inputHint,
      this.validator,
      this.prefixIcon,
      this.isPassword = false,
      this.inputHintColor,
      this.onChanged,
      this.textInputAction = TextInputAction.done,
      this.minLines = 1,
      this.contentPadding =
          const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      this.floatingLabelBehavior = FloatingLabelBehavior.always,
      required this.name,
        this.inputFormatters,
        this.autofocus = false,
      })
      : super(key: key);

  @override
  _CustomInputState createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.isPassword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
                    cursorColor: Colors.black,
      autofocus: widget.autofocus,
      controller: widget.controller,
      textInputAction: widget.textInputAction,
      minLines: widget.minLines,
      maxLines: widget.minLines,
      style: Theme.of(context)
          .textTheme
          .bodyLarge!
          .copyWith(color: widget.inputHintColor),
      obscureText: _obscureText,
      keyboardType: widget.isNumber ? TextInputType.number : null,
      inputFormatters: widget.inputFormatters ??
          (widget.isNumber
              ? <TextInputFormatter>[
            FilteringTextInputFormatter.digitsOnly
          ]
              : null),
      decoration: buildInputDecoration(context,
          inputHint: widget.inputHint,
          isPassword: widget.isPassword,
          borderColor: Colors.black12,

          obscureText: _obscureText, onSuffixIconTap: () {
        setState(() {
          _obscureText = !_obscureText;
        });
      },
          prefixIcon: widget.prefixIcon,
          inputHintColor: widget.inputHintColor,
          textInputAction: widget.textInputAction,
          contentPadding: widget.contentPadding,
          floatingLabelBehavior: widget.floatingLabelBehavior,
          minLines: widget.minLines),
      validator: widget.validator,
      name: widget.name,
    );
  }
}
