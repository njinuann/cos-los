class DisbursementItem {
  String buName;
  String termCode;
  String amount;
  String customerNo;
  String product;
  String dateTime;
  String termValue;
  String loanOfficer;
  String name;

  DisbursementItem({
    required this.buName,
    required this.termCode,
    required this.amount,
    required this.customerNo,
    required this.product,
    required this.dateTime,
    required this.termValue,
    required this.loanOfficer,
    required this.name,
  });

  factory DisbursementItem.fromJson(Map<String, dynamic> json) {
    return DisbursementItem(
      buName: json['BU_NM'] ?? '',
      termCode: json['TERM_CODE'] ?? '',
      amount: json['AMOUNT'] ?? '',
      customerNo: json['CUSTOMER_NO'] ?? '',
      product: json['PRODUCT'] ?? '',
      dateTime: json['DATE_TIME'] ?? '',
      termValue: json['TERM_VALUE'] ?? '',
      loanOfficer: json['LOAN_OFFICER'] ?? '',
      name: json['NAME'] ?? '',
    );
  }
}
