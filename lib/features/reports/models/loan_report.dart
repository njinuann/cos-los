class LoanReport {
  final int applicationId;
  final String referenceNumber;
  final String customerNumber;
  final String customerName;
  final int productId;
  final String productName;
  final double loanAmount;
  final String loanAccountNumber;
  final String status;
  final DateTime? createdDate;

  LoanReport({
    required this.applicationId,
    required this.referenceNumber,
    required this.customerNumber,
    required this.customerName,
    required this.productId,
    required this.productName,
    required this.loanAmount,
    required this.loanAccountNumber,
    required this.status,
    this.createdDate,
  });

  factory LoanReport.fromJson(Map<String, dynamic> json) {
    return LoanReport(
      applicationId: json['applicationId'] ?? 0,
      referenceNumber: json['referenceNumber'] ?? '',
      customerNumber: json['customerNumber'] ?? '',
      customerName: json['customerName'] ?? '',
      productId: json['productId'] ?? 0,
      productName: json['productName'] ?? '',
      loanAmount: (json['loanAmount'] ?? 0).toDouble(),
      loanAccountNumber: json['loanAccountNumber'] ?? '',
      status: json['status'] ?? '',
      createdDate: json['createdDate'] != null
          ? DateTime.tryParse(json['createdDate'])
          : null,
    );
  }

  factory LoanReport.fromMap(Map<String, dynamic> json) {
    return LoanReport.fromJson(json);
  }
}