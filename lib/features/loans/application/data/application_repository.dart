import 'package:nawiriapp/features/loans/application/data/application_service.dart';
import 'package:nawiriapp/features/loans/application/models/application_dropdows.dart';
import 'package:nawiriapp/features/loans/application/models/loan_application.dart';
import 'package:nawiriapp/features/loans/application/models/loan_application_response.dart';

class ApplicationRepository {
  final ApplicationService applicationService;

  ApplicationRepository({required this.applicationService});

  Future<ApplicationDropdowns> queryInitialData() async {
    final response = await applicationService.queryInitialData();

    if(response['success'] == true){
      return ApplicationDropdowns.fromJson(response['data']);
    }

    throw Exception(response['message'] ?? 'Failed to fetch dropdown data');
  }

  Future<LoanApplicationResponse> createLoanApplication(LoanApplication application) async {
    final response = await applicationService.createLoanApplication(application);
    print("loan application response $response");
    if(response['success'] == true){
      return LoanApplicationResponse.fromJson(response['data']);
    }
    throw Exception(response['message'] ?? 'Failed to create loan application');
  }
}