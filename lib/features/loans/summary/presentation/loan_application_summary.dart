import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/core/components/custom_button.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/documents/provider/document_provider.dart';
import 'package:nawiriapp/features/loans/application/models/loan_application_response.dart';
import 'package:nawiriapp/features/loans/application/presentation/loan_application.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/simulation/provider/simulation_provider.dart';
import 'package:nawiriapp/features/loans/summary/widgets/collateral_summary_card.dart';
import 'package:nawiriapp/features/loans/summary/widgets/customer_summary_card.dart';
import 'package:nawiriapp/features/loans/summary/widgets/document_summary_card.dart';
import 'package:nawiriapp/features/loans/summary/widgets/financial_summary.dart';
import 'package:nawiriapp/features/loans/summary/widgets/loan_summary_card.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:provider/provider.dart';

class LoanApplicationSummary extends StatefulWidget {
  final LoanJourney journey;
  const LoanApplicationSummary({required this.journey, super.key});

  @override
  State<LoanApplicationSummary> createState() => _LoanApplicationSummaryState();
}

class _LoanApplicationSummaryState extends State<LoanApplicationSummary> {

  void _handleBack(BuildContext context) {
    _isSubmitting ? _showDiscardConfirmation : Navigator.pop(context);
  }

  bool _isSubmitting = false;

  // Future<void> _showResultDialog({
  //   required bool success,
  //   required String message,
  // }) async {
  //   await showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (_) => AlertDialog(
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(12),
  //       ),
  //       title: Row(
  //         children: [
  //           Icon(
  //             success ? Icons.check_circle : Icons.error,
  //             color: success ? Colors.green : Colors.red,
  //           ),
  //           const SizedBox(width: 8),
  //           Text(success ? "Success" : "Application Failed"),
  //         ],
  //       ),
  //       content: Text(message),
  //       actions: [
  //         Row(
  //     children: [
  //         CustomButton(
  //           onPressed: () => Navigator.pop(context),
  //           label: ("OK"),
  //           gradientEnd: AppTheme.primaryColor,
  //           gradientStart: AppTheme.primaryColor,
  //         ),
  //       CustomButton(
  //         onPressed: () {
  //           showDialog(
  //             context: context,
  //             barrierDismissible: false,
  //             builder: (context) {
  //               return AlertDialog(
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(12),
  //                 ),
  //                 title: const Row(
  //                   children: [
  //                     Icon(
  //                       Icons.warning_amber_rounded,
  //                       color: Colors.orange,
  //                     ),
  //                     SizedBox(width: 8),
  //                     Text('Discard Application?'),
  //                   ],
  //                 ),
  //                 content: const Text(
  //                   'Are you sure you want to cancel? '
  //                       'The entire application and all information entered so far will be discarded.',
  //                 ),
  //                 actions: [
  //                   TextButton(
  //                     onPressed: () {
  //                       Navigator.pop(context);
  //                     },
  //                     child: const Text('No, Keep Application'),
  //                   ),
  //                   CustomButton(
  //                     onPressed: () {
  //                       context.read<ApplicationProvider>().clearSelection();
  //                       context.read<CustomerProvider>().clearSelection();
  //                       context.read<SimulationProvider>().clearSelection();
  //
  //
  //                       Navigator.pop(context);
  //                       Navigator.of(context).pushReplacementNamed('/home');
  //                     },
  //                     label: 'Yes, Discard',
  //                     gradientEnd: Colors.red,
  //                     gradientStart: Colors.red,
  //                   ),
  //                 ],
  //               );
  //             },
  //           );
  //         },
  //         label: 'Cancel',
  //         gradientEnd: AppTheme.buttonColor,
  //         gradientStart: AppTheme.buttonColor,
  //       ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Future<void> _showResultDialog({
    required bool success,
    required String message,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Row(
          children: [
            Icon(
              success ? Icons.check_circle : Icons.error,
              color: success ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                success ? "Success" : "Application Failed",
              ),
            ),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK',
            style: TextStyle(color: AppTheme.primaryColor),),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _showDiscardConfirmation();
            },
            child: const Text(
              'close',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _showDiscardConfirmation() async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Row(
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: Colors.orange,
            ),
            SizedBox(width: 8),
            Expanded(
              child: Text('Discard Application?'),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to cancel? '
              'The entire application and all information entered so far '
              'will be discarded.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'No, Keep Application',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              // Close discard dialog
              Navigator.pop(dialogContext);
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/home',
                    (route) => false,
              );
            },
            child: const Text(
              'Yes, Discard',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleContinue() async {
    if (_isSubmitting) return;

    setState(() {
      _isSubmitting = true;
    });

    try{
      final provider = context.read<ApplicationProvider>();
      final result =   await provider.createLoanApplication(provider.application);

      debugPrint('inside summary: ${result}');

      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
      });

      debugPrint('Result status: ${result?.status}');
      debugPrint('Result message: ${result?.message}');
      debugPrint('Result message: ${result?.toString()}');

      if (result == null) {
        await _showResultDialog(
          success: false,
          message: 'Failed to create loan application.',
        );
        return;
      }

      if (result != null && result.status == 'SUBMITTED') {
        await _showResultDialog(
          success: true,
          message: result.message?.isNotEmpty == true
              ? result.message!
              : 'Loan application submitted successfully.',
        );
      }

      if (!mounted) return;

        Navigator.of(context).pushNamedAndRemoveUntil(
          "/home",
              (route) => false,
        );
    }catch(e){
      if (!mounted) return;

      setState(() {
        _isSubmitting = false;
      });

      debugPrint('Create loan application error: $e');

      await _showResultDialog(
        success: false,
        message: 'Failed to create loan application.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return  WillPopScope(
        onWillPop: () async {
          _handleBack(context);
          return false;
        },
        child: Scaffold(
            appBar: AppBar(
                backgroundColor: AppTheme.primaryColor,
                elevation: 0,
                title: Text(
                  "Loan Application Summary",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppTheme.wvWhite,
                      fontSize: 18),
                  textAlign: TextAlign.start,
                ),
                leading: IconButton(
                    onPressed: () => _handleBack(context),
                    icon: const Icon(Icons.arrow_back_sharp,
                        color: AppTheme.wvWhite)),
                systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: AppTheme.primaryColor,
                  statusBarIconBrightness: Brightness.dark,
                )),
          body:  SafeArea(
            child: Column(
                children: [
                const SizedBox(height: 10),
                  LoanStepper(journey:widget.journey,currentStep: LoanStep.confirmation),
            const SizedBox(height: 10),
                  Expanded(child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [

                        CustomerSummaryCard(journey: widget.journey),
                        const SizedBox(height: 16),
                        LoanSummaryCard(journey: widget.journey),
                        // const SizedBox(height: 16),
                        // CollateralSummaryCard(journey: widget.journey),
                        const SizedBox(height: 16),
                        DocumentSummaryCard(),
                        const SizedBox(height: 16),

                        if (_shouldShowButton())
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: MediaQuery.of(context).size.width * 0.05,
                            ),
                            child: CustomButton(
                              label: _isSubmitting
                                  ? 'Creating Application...'
                                  : 'Create Credit Application',
                              onPressed: _isSubmitting ? () {} : _handleContinue,
                            ),
                          ),
                      ],
                    ),
                  ),
                  ),
            ],
            ),
          ),
        ),
    );
    }
  }

bool _shouldShowButton() {
  return true;
}

String _getButtonLabel() {
  return "Create Credit Application";
}

