import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/features/loans/application/models/loan_application.dart';

class ApplicationService {
  final ApiClient apiClient;

  ApplicationService({required this.apiClient});

  Future<Map<String,dynamic>> queryInitialData() async {
    final response = await apiClient.get('/loans/fetchDropDowns');
    return response;
  }

  Future<Map<String,dynamic>> createLoanApplication(LoanApplication application) async {
    final response = await apiClient.post('/loan-origination',body:application.toJson(),);
    return response;
  }
}