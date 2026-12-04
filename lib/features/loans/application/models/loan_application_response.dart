class LoanApplicationResponse {
  String? applicationId;
  String? applicationNumber;
  String? loanAccountNumber;
  String? workflowReference;
  String? status;
  String? message;

  LoanApplicationResponse({
    this.applicationId,
    this.applicationNumber,
    this.loanAccountNumber,
    this.workflowReference,
    this.status,
    this.message,
  });

  factory LoanApplicationResponse.fromJson(Map<String, dynamic> json) {
    return LoanApplicationResponse(
      applicationId: json['applicationId']?.toString(),
      applicationNumber: json['applicationNumber']?.toString(),
      loanAccountNumber: json['loanAccountNumber']?.toString(),
      workflowReference: json['workflowReference']?.toString(),
      status: json['status']?.toString(),
      message: json['message']?.toString(),
    );
  }

  @override
  String toString() {
    return 'LoanApplicationResponse{applicationId: $applicationId, applicationNumber: $applicationNumber, loanAccountNumber: $loanAccountNumber, workflowReference: $workflowReference, status: $status, message: $message}';
  }
}