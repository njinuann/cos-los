import 'package:nawiriapp/core/network/api_client.dart';

class DetailService {
  final ApiClient apiClient;

  DetailService({required this.apiClient});

  Future<Map<String,dynamic>> queryDetailService(int applicationId) async {
    final response = await apiClient.get('/loan-origination/$applicationId',);
    return response;
  }

  Future<Map<String, dynamic>> queryDocuments(int applicationId) async {
    return await apiClient.get(
      '/loan-origination/$applicationId/documents',
    );
  }
}