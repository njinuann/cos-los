import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';

class LoanProduct {
  String productId;
  String productCode;
  String productDescription;
  String termCode;
  String termValue;
  String creditTypeId;
  String minimumLoanAmount;
  String maximumLoanAmount;
  String minimumAge;
  String maximumAge;
  String interestRate;
  List<DropdownOption> purposeOfCredit;

  LoanProduct({
    required this.productId,
    required this.productCode,
    required this.productDescription,
    required  this.termCode,
    required  this.termValue,
    required  this.creditTypeId,
    required  this.minimumLoanAmount,
    required  this.maximumLoanAmount,
    required  this.minimumAge,
    required  this.maximumAge,
    required  this.interestRate,
    required this.purposeOfCredit,
  });

  factory LoanProduct.fromJson(Map<String, dynamic> json) {
    return LoanProduct(
      productId: json['productId']?.toString() ?? '',
      productCode: json['productCode']?.toString() ?? '',
      productDescription: json['productDescription']?.toString() ?? '',
      termCode: json['termCode']?.toString() ?? '',
      termValue: json['termValue']?.toString() ?? '',
      creditTypeId: json['creditTypeId']?.toString() ?? '',
      minimumLoanAmount: json['minimumLoanAmount']?.toString() ?? '',
      maximumLoanAmount: json['maximumLoanAmount']?.toString() ?? '',
      minimumAge: json['minimumAge']?.toString() ?? '',
      maximumAge: json['maximumAge']?.toString() ?? '',
      interestRate: json['interestRate']?.toString() ?? '',
      purposeOfCredit: ((json['purposeOfCredit'] as List?) ?? []).map((e) => DropdownOption.forPurposeOfCredit(e as Map<String, dynamic>)).toList(),
    );
  }

  @override
  String toString() {
    return 'LoanProduct{productId: $productId, productCode: $productCode, productDescription: $productDescription, termCode: $termCode, termValue: $termValue, creditTypeId: $creditTypeId, minimumLoanAmount: $minimumLoanAmount, maximumLoanAmount: $maximumLoanAmount, minimumAge: $minimumAge, maximumAge: $maximumAge, interestRate: $interestRate}';
  }
}
