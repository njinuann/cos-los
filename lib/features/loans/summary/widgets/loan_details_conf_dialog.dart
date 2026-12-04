import 'package:flutter/material.dart';
import 'package:nawiriapp/core/components/custom_button.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';

class LoanDetailsDialog {
  static Future<bool> show(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Colors.orange,
              ),
              SizedBox(width: 10),
              Text("Change Loan Details"),
            ],
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Changing the loan details will discard the current loan details.",
              ),
              SizedBox(height: 12),
              Text(
                "You will be returned to credit type selection and will need to complete the application again.",
              ),
              SizedBox(height: 12),
              Text(
                "Do you want to continue?",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: () => Navigator.pop(context, false),
                    label: "Cancel",
                    gradientStart: Colors.grey.shade300,
                    gradientEnd: Colors.grey.shade300,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    onPressed: () => Navigator.pop(context, true),
                    label: "Continue",
                    gradientStart: AppTheme.primaryColor,
                    gradientEnd: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );

    return result ?? false;
  }
}