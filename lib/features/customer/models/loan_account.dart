import 'package:nawiriapp/features/products/model/product.dart';

class LoanAccount {
  String accountName;
  String accountNumber;
  String approvedAmount;
  String payOffBalance;
  String startDate;
  String maturityDate;
  String status;
  Product product;

  LoanAccount({
    required this.accountName,
    required this.accountNumber,
    required this.payOffBalance,
    required this.startDate,
    required this.maturityDate,
    required this.status,
    required this.approvedAmount,
    required this.product,
  });

  factory LoanAccount.fromJson(Map<String, dynamic> json) {
    return LoanAccount(
      accountName: json['accountName']?.toString() ?? '',
      accountNumber: json['accountNumber']?.toString() ?? '',
      payOffBalance: json['payOffBalance']?.toString() ?? '',
      startDate: json['startDate']?.toString() ?? '',
      maturityDate: json['maturityDate']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      approvedAmount: json['approvedAmount']?.toString() ?? '',
      product: Product.fromJson(
        json['product'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
}
