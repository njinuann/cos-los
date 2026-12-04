import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/core/constants/Constants.dart';

import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:nawiriapp/features/customer/models/loan_account.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/loans/application/presentation/loan_application.dart';
import 'package:nawiriapp/features/products/presentation/select_credit.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:nawiriapp/helpers/custom_flat_button.dart';
import 'package:provider/provider.dart';

class LoanEnquiryScreen extends StatefulWidget {

  final LoanJourney journey;

  const LoanEnquiryScreen({super.key ,required this.journey});

  @override
  State<LoanEnquiryScreen> createState() => _LoanEnquiryScreenState();
}

class _LoanEnquiryScreenState extends State<LoanEnquiryScreen> {

  Customer? customer;

  @override
  void initState() {
    super.initState();
    customer = context.read<CustomerProvider>().selectedCustomer!;
  }

  void _handleBack(BuildContext context) {
    Navigator.pop(context);
  }

  void _handleLoanSimulation(BuildContext context) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => SelectCredit(journey: LoanJourney.simulation),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        elevation: 0,
        title: Text(
          "Loan Enquiry",
          style: Theme
              .of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppTheme.wvWhite,
              fontSize: 18),
          textAlign: TextAlign.start,
        ),
        leading: IconButton(
          onPressed: () => _handleBack(context),
          icon: const Icon(Icons.arrow_back_sharp), color: AppTheme.wvWhite,
        ),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: AppTheme.primaryColor,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          LoanStepper(journey: widget.journey, currentStep: LoanStep.enquiry),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildCustomerHeader(),
                const SizedBox(height: 24),
                Text(
                  'Existing Loans (${customer!.loanAccounts.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                if (customer!.loanAccounts.isEmpty)
                  _buildEmptyLoansMessage()
                else
                  ...customer!.loanAccounts
                      .map((loan) => _buildLoanCard(loan)),
              ],
            ),
          ),
          _buildActionBar(context),
        ],
      ),
    );
  }

  Widget _buildCustomerHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(253, 253, 255, 1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color.fromRGBO(0, 0, 235, 0.11)),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            child: Icon(Icons.account_circle_outlined, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  customer!.customerName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Cust No: ${customer!.customerNo} • ID: ${customer!.idNumber}",
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 2),
                Text(
                  customer!.mobileNumber,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoanCard(LoanAccount loan) {
    final isActive = loan.status.toUpperCase() == 'ACTIVE';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color.fromRGBO(0, 0, 235, 0.11)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  loan.accountName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: isActive
                      ? Colors.green.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  loan.status.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isActive ? Colors.green[800] : Colors.black54,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text("Acct: ${loan.accountNumber}",
              style: const TextStyle(fontSize: 13, color: Colors.black54)),
          Text("Matures: ${loan.maturityDate}",
              style: const TextStyle(fontSize: 13, color: Colors.black54)),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Payoff balance",
                  style: TextStyle(fontSize: 13, color: Colors.black54)),
              Text(
                "KES ${loan.payOffBalance}",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyLoansMessage() {
    return Container(
      padding: const EdgeInsets.all(20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(253, 253, 255, 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Text(
        "This customer has no existing loans.",
        style: TextStyle(color: Colors.black54),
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
            _handleLoanSimulation(context);
          },
          color: AppTheme.primaryColor,
          text: "Simulate New Loan",
        ),
      ),
    );
  }
}