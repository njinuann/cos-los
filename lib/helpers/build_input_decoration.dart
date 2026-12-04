import 'package:flutter/material.dart';

InputDecoration buildInputDecoration(BuildContext context,
    {isPassword = false,
    obscureText = false,
    isSearch = false,
    VoidCallback? onSuffixIconTap,
    Widget? prefixIcon,
    required String inputHint,
    String? inputLabel,
    TextStyle? hintStyle,
    Color? inputHintColor,
    contentPadding = const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
    floatingLabelBehavior = FloatingLabelBehavior.never,
    minLines = 1,
    errorText,
    Widget? suffixIcon,
    textInputAction = TextInputAction.done,
    Color? borderColor,
    Color? backgroundColor = Colors.white,
    String? prefixText = ''}) {
  final borderRadius = BorderRadius.circular(10);
  return InputDecoration(
    prefixText: prefixText,
    prefixStyle: const TextStyle(color: Colors.black, fontSize: 16),
    filled: true,
    fillColor: backgroundColor ?? Theme.of(context).colorScheme.background,
    // ignore: prefer_if_null_operators
    suffixIcon: suffixIcon != null
        ? InkWell(onTap: onSuffixIconTap, child: suffixIcon)
        : isPassword
            ? InkWell(
                onTap: onSuffixIconTap,
                child: Icon(
                  obscureText ? Icons.visibility_off : Icons.remove_red_eye,
                  size: Theme.of(context).textTheme.titleLarge!.fontSize,
                  color: Theme.of(context).primaryColor,
                ),
              )
            : null,
    errorText: errorText,
    errorMaxLines: 5,
    prefixIcon: prefixIcon,

    focusedBorder: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: Theme.of(context).focusColor,
        width: 1,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: borderColor ?? Theme.of(context).colorScheme.secondary,
        width: 1,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: Colors.red ?? Theme.of(context).colorScheme.error,
        width: 2,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: borderColor ?? Theme.of(context).colorScheme.error,
        width: 1,
      ),
    ),

    hintText: inputHint,
    labelText: inputLabel ?? "",
    floatingLabelBehavior: floatingLabelBehavior,
    hintStyle: hintStyle?.copyWith(color: inputHintColor) ??
        Theme.of(context).textTheme.bodyLarge!.copyWith(color: inputHintColor),
    labelStyle:
        Theme.of(context).textTheme.bodyLarge!.copyWith(color: inputHintColor),
    contentPadding: contentPadding,
  );
}
