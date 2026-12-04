import 'package:nawiriapp/features/customer/models/customer.dart';

class EligibilityCheckParams {
  Customer? customer;
  String? maxLendingAmount;
  String hasLoan;
  String hasAkibaLoan;
  String hasActiveNW;
  String hasMinNW;
  String hasLoanArrears;

  EligibilityCheckParams(
      {
        this.customer,
        this.maxLendingAmount,
        required  this.hasLoan,
        required this.hasAkibaLoan,
        required  this.hasActiveNW,
        required  this.hasLoanArrears,
        required this.hasMinNW});

  factory EligibilityCheckParams.fromJson(Map<String, dynamic> json) {
    return EligibilityCheckParams(
      hasLoan: json['hasLoan']?.toString() ?? 'N',
      hasAkibaLoan: json['hasAkibaLoan']?.toString() ?? 'N',
      hasActiveNW: json['hasActiveNW']?.toString() ?? 'N',
      hasMinNW: json['hasMinNW']?.toString() ?? 'N',
      hasLoanArrears: json['hasLoanArrears']?.toString() ?? 'N',
    );
  }

}
