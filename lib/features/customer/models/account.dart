import 'package:nawiriapp/features/products/model/product.dart';

class Account {
  String accountNumber;
  String accountType;
  String accountName;
  String acctId;
  String status;
  Product product;
  String balance;
  String currencyCd;
  String isShareAccount;

  Account({
    required this.accountName,
    required this.accountType,
    required this.accountNumber,
    required this.acctId,
    required this.status,
    required this.currencyCd,
    required this.balance,
    required this.isShareAccount,
    required this.product,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      accountName: json['accountName']?.toString() ?? '',
      accountType: json['accountType']?.toString() ?? '',
      accountNumber: json['accountNumber']?.toString() ?? '',
      acctId: json['accountId']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      currencyCd: json['currencyCode']?.toString() ?? '',
      balance: json['balance']?.toString() ?? '',
      isShareAccount: json['isShareAccount']?.toString() ?? '',
      product: Product.fromJson(json['product'] as Map<String, dynamic>? ?? {},),
    );
  }
}
