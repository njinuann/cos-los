import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/loans/application/presentation/loan_application.dart';
import 'package:nawiriapp/features/loans/eligibility/models/eligibility_check_params.dart';
import 'package:nawiriapp/features/products/presentation/select_product.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:provider/provider.dart';

import '../../../../core/themes/app_theme.dart';

class EligibilityCheck extends StatefulWidget {
  final LoanJourney journey;

  EligibilityCheck({required this.journey, super.key});

  @override
  State<EligibilityCheck> createState() => _EligibilityCheckState();
}

class _EligibilityCheckState extends State<EligibilityCheck> {
  EligibilityCheckParams? eligibilityCheckParams;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final params = context.read<CustomerProvider>().eligibilityParams;

    setState(() {
      eligibilityCheckParams = params;
    });
  }

  static const _red = AppTheme.primaryColor;

  // Your existing eligibility logic — unchanged
  bool _isEligible() {
    final p = eligibilityCheckParams;
    return p?.hasLoanArrears == "N" &&
        p?.hasMinNW == "Y" &&
        p?.hasActiveNW == "Y";
  }

  // Build the list of display rows from params
  List<_CheckRow> get _rows {
    final p = eligibilityCheckParams!;
    return [
      _CheckRow(
        label: 'No existing loan',
        passNote: 'No active loan on record',
        failNote: 'Active loan detected',
        passed: p.hasLoan == "N",
      ),
      _CheckRow(
        label: 'No Akiba loan',
        passNote: 'No Akiba loan found',
        failNote: 'Active Akiba loan detected',
        passed: p.hasAkibaLoan == "N",
      ),
      // _CheckRow(
      //   label: 'No defaults',
      //   passNote: 'No default history found',
      //   failNote: 'Default history found',
      //   // matches your existing: hasDefaulted == "N" → display Y
      //   passed: p.hasDefaulted == "N",
      // ),
      // _CheckRow(
      //   label: 'No guarantor defaults',
      //   passNote: 'Clean guarantor record',
      //   failNote: 'Guarantor default detected',
      //   passed: p.hasGuarantedDefault == "N",
      // ),
      // _CheckRow(
      //   label: 'Monthly salary deposit',
      //   passNote: 'Regular deposits confirmed',
      //   failNote: 'No consistent salary deposit',
      //   passed: p.hasSalaryMonthlyDeposit == "Y",
      // ),
      _CheckRow(
        label: 'Active Nawiri account',
        passNote: 'Account in good standing',
        failNote: 'No active Nawiri account',
        passed: p.hasActiveNW == "Y",
      ),
      _CheckRow(
        label: 'Minimum net worth met',
        passNote: 'Above minimum threshold',
        failNote: 'Below minimum net worth',
        passed: p.hasMinNW == "Y",
      ),
      _CheckRow(
        label: 'No loan arrears',
        passNote: 'No arrears outstanding',
        failNote: 'Outstanding arrears detected',
        // matches your existing: hasLoanArrears == "N" → display Y
        passed: p.hasLoanArrears == "N",
      ),
    ];
  }

  int get _failCount => _rows.where((r) => !r.passed).length;

  void _handleContinue() {
    if (!_isEligible()) {
      _showPartialDialog();
    } else {
      _goToApplication();
    }
  }

  void _goToApplication() {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) => LoanApplicationScreen(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
  }

  void _handleBack() {
    // Navigator.push(
    //   context,
    //   PageRouteBuilder(
    //     pageBuilder: (_, animation, __) =>  SelectProduct(journey: widget.journey),
    //     transitionsBuilder: (_, animation, __, child) {
    //       return FadeTransition(
    //         opacity: animation,
    //         child: child,
    //       );
    //     },
    //   ),
    // );
    Navigator.pop(context);
  }

  void _showPartialDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Partially eligible',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w500)),
        content: Text(
          '$_failCount eligibility ${_failCount == 1 ? 'criterion' : 'criteria'} failed. '
              'Do you still want to proceed with the application?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _goToApplication();
            },
            child: const Text('Proceed anyway',
                style: TextStyle(color: _red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = eligibilityCheckParams!;
    final customer = p.customer;
    final eligible = _isEligible();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
        title: Text(
          "Eligibility Check",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppTheme.wvWhite,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          onPressed: () =>_handleBack(),
          icon: const Icon(Icons.arrow_back_sharp),color: AppTheme.wvWhite,
        ),
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor:AppTheme.primaryColor,
            statusBarIconBrightness: Brightness.dark,
          ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          LoanStepper(journey:widget.journey,currentStep: LoanStep.eligibility),
          const SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 20),
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  child: Column(
                    children: [
                      const Text(
                        'Loan pre-qualification',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 19,
                              backgroundColor: Colors.white,
                              child: Text(
                                customer!.customerName.isNotEmpty
                                    ? customer.customerName.substring(0,1).toUpperCase()
                                    : '',
                                style: const TextStyle(
                                  color: AppTheme.primaryColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),

                            Expanded(
                              child: Text(
                                customer.customerName,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _StatRow(maxAmount: p.maxLendingAmount),
                      const SizedBox(height: 14),
                    ],
                  ),
                  ),


                  // Section header
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'ELIGIBILITY CRITERIA',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                          letterSpacing: 0.5,
                        ),
                      ),
                      if (_failCount > 0)
                        _Pill(
                          label: '$_failCount failed',
                          bg: const Color(0xFFFCEBEB),
                          fg: const Color(0xFF791F1F),
                        )
                      else
                        _Pill(
                          label: 'All passed',
                          bg: const Color(0xFFEAF3DE),
                          fg: const Color(0xFF27500A),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Check rows
                  ..._rows.map((r) => _CheckTile(row: r)),
                  const SizedBox(height: 14),

                  // Verdict banner
                  _VerdictBanner(eligible: eligible, failCount: _failCount),
                  const SizedBox(height: 14),

                  // CTA
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _handleContinue,
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: widget.journey == LoanJourney.application ?  const Text('Continue application')  : const Text('Continue Simulation'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stat row (credit score + max amount) ─────────────────────
class _StatRow extends StatelessWidget {
  final String? maxAmount;
  const _StatRow({required this.maxAmount});

  @override
  Widget build(BuildContext context) {
    return  _StatCard(
            label: 'Max applicable',
            value: 'KES $maxAmount',
            valueColor: AppTheme.primaryColor,
            sub: 'Applied within range',
            barValue: 0.78,
            barColor: AppTheme.primaryColor,
            barMin: '0',
            barMax: 'KES $maxAmount',
          );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value, sub, barMin, barMax;
  final Color valueColor, barColor;
  final double barValue;
  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.sub,
    required this.barValue,
    required this.barColor,
    required this.barMin,
    required this.barMax,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.withOpacity(0.15), width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 3),
          Text(value,
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: valueColor)),
          Text(sub,
              style: const TextStyle(fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: barValue,
              minHeight: 5,
              backgroundColor: Colors.grey.withOpacity(0.15),
              color: barColor,
            ),
          ),
          const SizedBox(height: 3),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(barMin,
                  style:
                  const TextStyle(fontSize: 10, color: Colors.grey)),
              Text(barMax,
                  style:
                  const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Individual check tile ─────────────────────────────────────
class _CheckRow {
  final String label, passNote, failNote;
  final bool passed;
  const _CheckRow({
    required this.label,
    required this.passNote,
    required this.failNote,
    required this.passed,
  });
}

class _CheckTile extends StatelessWidget {
  final _CheckRow row;
  const _CheckTile({required this.row});

  @override
  Widget build(BuildContext context) {
    final p = row.passed;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: p
              ? const Color(0xFF97C459).withOpacity(0.55)
              : const Color(0xFFF09595).withOpacity(0.55),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: p
                  ? const Color(0xFFEAF3DE)
                  : const Color(0xFFFCEBEB),
              shape: BoxShape.circle,
            ),
            child: Icon(
              p ? Icons.check_rounded : Icons.close_rounded,
              size: 15,
              color: p
                  ? const Color(0xFF3B6D11)
                  : const Color(0xFFA32D2D),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(row.label,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.black87)),
                Text(
                  p ? row.passNote : row.failNote,
                  style: const TextStyle(
                      fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Verdict banner ───────────────────────────────────────────
class _VerdictBanner extends StatelessWidget {
  final bool eligible;
  final int failCount;
  const _VerdictBanner({required this.eligible, required this.failCount});

  @override
  Widget build(BuildContext context) {
    if (eligible) {
      return _Banner(
        icon: Icons.check_circle_outline_rounded,
        iconColor: const Color(0xFF3B6D11),
        bg: const Color(0xFFEAF3DE),
        borderColor: const Color(0xFF97C459),
        title: 'Fully eligible',
        titleColor: const Color(0xFF27500A),
        note: 'All criteria passed — ready to proceed',
        noteColor: const Color(0xFF3B6D11),
      );
    }
    if (failCount <= 2) {
      return _Banner(
        icon: Icons.warning_amber_rounded,
        iconColor: const Color(0xFF854F0B),
        bg: const Color(0xFFFAEEDA),
        borderColor: const Color(0xFFEF9F27),
        title: 'Partially eligible',
        titleColor: const Color(0xFF633806),
        note: '$failCount criteria failed — review before proceeding',
        noteColor: const Color(0xFF854F0B),
      );
    }
    return _Banner(
      icon: Icons.cancel_outlined,
      iconColor: const Color(0xFFA32D2D),
      bg: const Color(0xFFFCEBEB),
      borderColor: const Color(0xFFF09595),
      title: 'Not eligible',
      titleColor: const Color(0xFF791F1F),
      note: '$failCount criteria failed — application cannot proceed',
      noteColor: const Color(0xFFA32D2D),
    );
  }
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final Color iconColor, bg, borderColor, titleColor, noteColor;
  final String title, note;
  const _Banner({
    required this.icon,
    required this.iconColor,
    required this.bg,
    required this.borderColor,
    required this.title,
    required this.titleColor,
    required this.note,
    required this.noteColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: borderColor.withOpacity(0.6), width: 0.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: titleColor)),
                Text(note,
                    style: TextStyle(fontSize: 11, color: noteColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Tiny reusables ───────────────────────────────────────────
class _Pill extends StatelessWidget {
  final String label;
  final Color bg, fg;
  const _Pill({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              fontSize: 11, fontWeight: FontWeight.w500, color: fg)),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  const _CircleButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Center(child: child),
      ),
    );
  }
}