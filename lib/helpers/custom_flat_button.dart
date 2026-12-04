import 'package:flutter/material.dart';

class CustomFlatButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final Color? color;
  final Color textColor;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;
  final double borderRadius;
  final double? elevation;
  final Widget? icon;

  const CustomFlatButton(
      {Key? key,
      this.onPressed,
      required this.text,
      this.color,
      this.padding = const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      this.fontSize = 14,
      this.borderRadius = 15,
      this.elevation = 6,
      this.icon,
      this.textColor = Colors.white})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: color ?? Theme.of(context).primaryColor,
          padding: padding,
          minimumSize: Size.zero,
          elevation: elevation,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: textColor,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            icon ?? Container(),
            icon != null
                ? const SizedBox(
                    width: 20,
                  )
                : Container(),
          ],
        ),
      ),
    );
  }
}
