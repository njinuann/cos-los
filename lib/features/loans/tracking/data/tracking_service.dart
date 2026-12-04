import 'package:nawiriapp/core/network/api_client.dart';

class TrackingService {
  final ApiClient apiClient;

  TrackingService({required this.apiClient});

  Future<Map<String,dynamic>> queryLoanTimeline(int applicationId) async {
    return await apiClient.get('/loans/$applicationId/timeline');
  }
}