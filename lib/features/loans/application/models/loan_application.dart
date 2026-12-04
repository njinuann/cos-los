import 'package:nawiriapp/features/loans/simulation/models/simulation_response.dart';
import 'package:nawiriapp/features/customer/models/account.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:nawiriapp/features/documents/model/loan_document.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/loans/collateral/models/collateral.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_request.dart';
import 'package:nawiriapp/features/products/model/loan_product.dart';

class LoanApplication {
  Customer? customer;
  LoanProduct? loanProduct;
  Account? disbursementAcct;
  List<Collateral>? collateral;
  String? termCode;
  String? termValue;
  DropdownOption? purposeOfCredit;
  List<LoanDocument>? loanDocuments;
  DropdownOption? creditType;
  double? amount;
  String? remarks;
  String? interestRate;
  String? numberOfPayments;
  String? firstPaymentDate;

  SimulationRequest? simulationRequest;


  Map<String, dynamic> toJson() {
    return {
      "customerNo": customer!.customerNo,
      "productId": loanProduct!.productId,
      "loanAmount": amount,
      "settlementAccount":disbursementAcct?.accountNumber,
      "interestRate": interestRate,
      "numberOfPayments": numberOfPayments,
      "firstPaymentDate": firstPaymentDate,
      "repayFrequencyValue": termValue,
      "repayFrequencyCode": termCode,
      "remarks": remarks,
      // "documents": loanDocuments!.map((e) => e.toJson()).toList(),
      // "collateral": collateral!.map((e) => e.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'LoanApplication{customer: $customer, loanProduct: $loanProduct,disbursementAcct: $disbursementAcct, termCode: $termCode, termValue: $termValue, purposeOfCredit: $purposeOfCredit, remarks: $remarks, interestRate: $interestRate, numberOfPayments: $numberOfPayments, firstPaymentDate: $firstPaymentDate}';
  }
}