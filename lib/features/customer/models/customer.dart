import 'package:nawiriapp/features/customer/models/account.dart';
import 'package:nawiriapp/features/loans/eligibility/models/eligibility_check_params.dart';

import 'loan_account.dart';

class Customer {
  String customerId;
  String customerNo;
  String customerName;
  String mobileNumber;
  String status;
  String idNumber;
  List<Account> depositAccounts;
  List<LoanAccount> loanAccounts;
  EligibilityCheckParams eligibilityCheckParams;

  Customer({
    required this.customerName,
    required this.customerId,
    required this.customerNo,
    required this.mobileNumber,
    required this.idNumber,
    required this.status,
    required this.depositAccounts,
    required this.loanAccounts,
    required this.eligibilityCheckParams,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      customerId: json['customerId']?.toString() ?? '',
      customerNo: json['customerNo']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      mobileNumber: json['mobileNumber']?.toString() ?? '',
      idNumber: json['idNumber']?.toString() ?? '',
      status: json['status']?.toString() ?? '',

      depositAccounts: (json['depositAccounts'] as List? ?? [])
          .map((e) => Account.fromJson(e))
          .toList(),

      loanAccounts: (json['loanAccounts'] as List? ?? [])
          .map((e) => LoanAccount.fromJson(e))
          .toList(),

      eligibilityCheckParams: EligibilityCheckParams.fromJson(
        json['eligibilityCheckParams'] ?? {},
      ),
    );
  }

  @override
  String toString() {
    return 'Customer{customerId: $customerId, customerNo: $customerNo, customerName: $customerName, mobileNumber: $mobileNumber, status: $status, idNumber: $idNumber, depositAccounts: $depositAccounts, loanAccounts: $loanAccounts, eligibilityCheckParams: $eligibilityCheckParams}';
  }
}
