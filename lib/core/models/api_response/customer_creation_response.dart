/*This is the response object that will handle the response when you do customer creation*/
class CustomerCreationResponse {
  late final String responseCode;
  final String agentId;
  final String operation;
  final String responseMsg;
  final String deviceId;

  CustomerCreationResponse({
    required this.responseCode,
    required this.agentId,
    required this.operation,
    required this.responseMsg,
    required this.deviceId,
  });

  factory CustomerCreationResponse.fromJson(Map<String, dynamic> json) {
    return CustomerCreationResponse(
      responseCode: '${json['RESPONSE_CODE'] ?? ''}'.trim(),
      agentId: '${json['AGENT_ID'] ?? ''}'.trim(),
      operation: '${json['OPERATION'] ?? ''}'.trim(),
      responseMsg: '${json['RESPONSE_MSG'] ?? ''}'.trim(),
      deviceId: '${json['DEVICE_ID'] ?? ''}'.trim(),
    );
  }

  Map<String, dynamic> toJson() => {
        'RESPONSE_CODE': responseCode,
        'AGENT_ID': agentId,
        'OPERATION': operation,
        'RESPONSE_MSG': responseMsg,
        'DEVICE_ID': deviceId,
      };

  bool get isSuccess => responseCode == '00';
  // responseCode == Constants.XAPI_APPROVED; // XAPI_APPROVED
  bool get isError => !isSuccess;
}
