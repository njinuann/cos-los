import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/features/loans/application/presentation/loan_application.dart';
import 'package:nawiriapp/features/loans/simulation/models/loan_schedule.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_response.dart';
import 'package:nawiriapp/features/loans/simulation/provider/simulation_provider.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:nawiriapp/helpers/custom_flat_button.dart';
import 'package:provider/provider.dart';

import '../../../../core/themes/app_theme.dart';

class LoanSimulationScreen extends StatefulWidget {
  final LoanJourney journey;
  const LoanSimulationScreen({super.key ,required this.journey});

  @override
  State<LoanSimulationScreen> createState() => _LoanSimulationScreenState();
}

class _LoanSimulationScreenState extends State<LoanSimulationScreen> {

  SimulationResponse? simulation;

  @override
  void initState() {
    simulation = context.read<SimulationProvider>().simulation;
  }

  final _currencyFormat = NumberFormat('#,##0.00');

  double _toDouble(double value) => (value) ?? 0.0;

  List<LoanSchedule> get _installments =>
      simulation!.schedule.where((s) => _toDouble(s.paymentAmount) > 0).toList();

  double get _totalPrincipal =>
      _installments.fold(
          0.0, (sum, s) => sum + _toDouble(s.principalRepayment));

  double get _totalInterest =>
      _installments.fold(0.0, (sum, s) => sum + _toDouble(s.interest));

  double get _totalRepayable =>
      _installments.fold(0.0, (sum, s) => sum + _toDouble(s.paymentAmount));

  double get _monthlyInstallment =>
      _installments.isNotEmpty
          ? _toDouble(_installments.first.paymentAmount)
          : 0.0;

  String _formatDate(String raw) {
    try {
      final parts = raw.split('/'); // dd/MM/yyyy
      final date = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
      return DateFormat('MMM d, yyyy').format(date);
    } catch (_) {
      return raw;
    }
  }

  void _handleBack(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final installments = _installments;

    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          elevation: 0,
          title: Text(
            "Loan Simulation",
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
      body: Column(
        children: [
          const SizedBox(height: 10),
          LoanStepper(journey:widget.journey,currentStep: LoanStep.simulation),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _summaryCard(
                        label: 'Monthly Installment',
                        value: _monthlyInstallment,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _summaryCard(
                        label: 'Total Repayable',
                        value: _totalRepayable,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _summaryCard(
                        label: 'Total Principal',
                        value: _totalPrincipal,
                        color: Colors.blueGrey,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _summaryCard(
                        label: 'Total Interest',
                        value: _totalInterest,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'REPAYMENT SCHEDULE (${installments.length} installments)',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: installments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final s = installments[index];
                return _installmentTile(s, index + 1);
              },
            ),
          ),
          _buildActionBar(context),
        ],
      ),
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: CustomFlatButton(
          onPressed: () {
            _handleLoanApplication(context);
          },
          color: AppTheme.primaryColor,
          text: "Create a Credit Application",
        ),
      ),
    );
  }

  void _handleLoanApplication(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) =>
            LoanApplicationScreen(journey: LoanJourney.application),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  Widget _summaryCard({
    required String label,
    required double value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'KES ${_currencyFormat.format(value)}',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _installmentTile(LoanSchedule s, int installmentNo) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.indigo.shade50,
            child: Text(
              '$installmentNo',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.indigo.shade700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDate(s.scheduleDate),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Principal: KES ${_currencyFormat.format(
                      _toDouble(s.principalRepayment))}  '
                      '·  Interest: KES ${_currencyFormat.format(
                      _toDouble(s.interest))}',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'KES ${_currencyFormat.format(_toDouble(s.paymentAmount))}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

}