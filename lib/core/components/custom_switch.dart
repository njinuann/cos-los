import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';

class CustomSwitch extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final String? activeText;
  final String? inactiveText;
  final TextStyle? labelStyle;
  final double? switchWidth;
  final double? switchHeight;
  final String? name;

  const CustomSwitch({
    Key? key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.activeText,
    this.inactiveText,
    this.labelStyle,
    this.switchWidth,
    this.switchHeight,
    this.name,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: labelStyle ?? TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            // border: Border.all(
            //   color: value
            //       ? activeColor ?? AppColorsvOrange
            //       : inactiveColor ?? Colors.grey.shade300,
            //   width: 1,
            // ),
          ),
          padding: EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 12,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (inactiveText != null && !value)
                Text(
                  inactiveText!,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                )
              else if (activeText != null && value)
                Text(
                  activeText!,
                  style: TextStyle(
                    fontSize: 12,
                    color: activeColor ?? AppTheme.buttonColor,
                  ),
                )
              else
                const Spacer(),

              SizedBox(
                width: switchWidth ?? 48,
                height: switchHeight ?? 28,
                child: Switch(
                  value: value,
                  onChanged: onChanged,
                  activeColor: activeColor ?? AppTheme.buttonColor,
                  inactiveTrackColor: inactiveColor ?? Colors.grey.shade300,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}