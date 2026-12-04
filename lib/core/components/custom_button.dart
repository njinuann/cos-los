import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color gradientStart;
  final Color gradientEnd;
  final bool? isSubmitting;

  const CustomButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.gradientStart = AppTheme.primaryColor,
    this.gradientEnd = AppTheme.primaryColor,
    this.isSubmitting = false,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isSubmitting == true ? null : onPressed,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [gradientStart, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          // child: isSubmitting == true
          //     ? const SpinKitThreeBounce(color: Colors.white, size: 25,)
          //     :
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
