class ApplicationsSummary {
  final int applicationId;
  final String applicationNumber;
  final String customerNumber;
  final String customerName;
  final int productId;
  final String productName;
  final double loanAmount;
  final String loanAccountNumber;
  final String status;
  final DateTime createdDate;

  ApplicationsSummary({
    required this.applicationId,
    required this.applicationNumber,
    required this.customerNumber,
    required this.customerName,
    required this.productId,
    required this.productName,
    required this.loanAmount,
    required this.loanAccountNumber,
    required this.status,
    required this.createdDate,
  });

  factory ApplicationsSummary.fromJson(Map<String, dynamic> json) {
    return ApplicationsSummary(
      applicationId: json['applicationId'] as int ?? 0,
      applicationNumber: json['applicationNumber']?.toString() ?? '',
      customerNumber: json['customerNumber']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      productId: json['productId'] as int,
      productName: json['productName']?.toString() ?? '',
      loanAmount: (json['loanAmount'] as num).toDouble(),
      loanAccountNumber: json['loanAccountNumber']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      createdDate: DateTime.parse(json['createdDate'] as String),
    );
  }
}