import 'package:nawiriapp/features/workflow/process/data/wf_service.dart';
import 'package:nawiriapp/features/workflow/process/models/wf_detail_response.dart';
import 'package:nawiriapp/features/workflow/process/models/wf_search_response.dart';

class WfRepository {
  final WfService wfService;

  WfRepository({required this.wfService});

  Future<WfSearchResponse> queryPendingApprovals(String userId) async {
   final response = await wfService.queryPendingApprovals(userId);
    return WfSearchResponse.fromJson(response);
  }

  Future<WfSearchResponse> queryMyApprovals(String userId) async {
    final response = await wfService.queryMyApprovals(userId);
    return WfSearchResponse.fromJson(response);
  }

  Future<WfDetailResponse> approveLoanApplication(int applicationId,String? comment) async {
    final response = await wfService.approveLoanApplication(applicationId, comment);
    return WfDetailResponse.fromJson(response);
  }

  Future<WfDetailResponse> declineLoanApplication(int applicationId,String comment) async {
    final response = await wfService.declineLoanApplication(applicationId, comment);
    return WfDetailResponse.fromJson(response);
  }

  Future<WfDetailResponse> returnLoanApplication(int applicationId,String comment) async {
    final response = await wfService.returnLoanApplication(applicationId, comment);
    return WfDetailResponse.fromJson(response);
  }


}