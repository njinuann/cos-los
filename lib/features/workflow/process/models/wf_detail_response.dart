class WfDetailResponse {
  int applicationId;
  String applicationNumber;
  String loanAccountNumber;
  String status;
  String message;


  WfDetailResponse({required this.applicationId,required this.applicationNumber,
    required  this.loanAccountNumber,required this.status,required this.message});

  factory WfDetailResponse.fromJson(Map<String, dynamic> json) {
    return WfDetailResponse(
      applicationId: json['applicationId'] as int? ?? 0,
      applicationNumber: json['applicationNumber']?.toString() ?? '',
      loanAccountNumber: json['loanAccountNumber']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
    );
  }


}