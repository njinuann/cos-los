import 'package:nawiriapp/core/network/api_client.dart';

class WfService {
  final ApiClient apiClient;

  WfService({required this.apiClient});

  Future<Map<String, dynamic>> queryPendingApprovals(String userId) async {
    try {
      final response = await apiClient.post('/loan-origination/search', body: {
        'officerId': userId,
        'status': "PENDING_APPROVAL",
      });
      print('response after: $response');
      return response;
    }catch(e){
      print("exception occurred $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> querySubmittedApprovals(String userId) async {
    try {
      final response = await apiClient.post('/loan-origination/search', body: {
        'officerId': userId,
        'status': "SUBMITTED",
      });
      print('response after: $response');
      return response;
    }catch(e){
      print("exception occurred $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> queryMyApprovals(String userId) async {
    final response = await apiClient.post('/loan-origination/search', body: {
      'officerId':userId,
    });
    print('response after: $response');
    return response;
  }

  Future<Map<String,dynamic>> approveLoanApplication(int applicationId ,String? comment) async {
    final response = await apiClient.post('/loan-approvals/approve',body:{
      'applicationId':applicationId,
      'remarks':comment,
    });
    print("approveLoanApplication: $response");

    return response;
  }

  Future<Map<String,dynamic>> declineLoanApplication(int applicationId, String comment) async {
    final response = await apiClient.post('/loan-approvals/reject',body:{
    'applicationId':applicationId,
    'remarks':comment,
        });
    print("declineLoanApplication: $response");
  return response;
  }

  Future<Map<String,dynamic>> returnLoanApplication(int applicationId, String comment) async {
    final response = await apiClient.post('/loan-approvals/return',body:{
      'applicationId':applicationId,
      'remarks':comment,
    });
    print("returnLoanApplication: $response");
    return response;
  }
}