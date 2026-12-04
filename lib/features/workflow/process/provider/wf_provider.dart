import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/features/workflow/process/data/wf_repository.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';
import 'package:nawiriapp/features/workflow/process/models/wf_detail_response.dart';
import 'package:nawiriapp/features/workflow/process/models/wf_search_response.dart';

class WfProvider extends ChangeNotifier {
  final WfRepository wfRepository;
  List<ApplicationsSummary>? _summary;
  List<ApplicationsSummary>? _mySummary;

  WfProvider({required this.wfRepository});

  Future<List<ApplicationsSummary>?> queryPendingApprovals(
      String userId) async {
    WfSearchResponse response =
        await wfRepository.queryPendingApprovals(userId);
    print("response: $response");
    _summary = response.data;
    notifyListeners();
    return _summary;
  }

  Future<List<ApplicationsSummary>?> queryMyApprovals(String userId) async {
    print("response mySummaries: $userId");
    WfSearchResponse response = await wfRepository.queryMyApprovals(userId);
    print("response mySummaries: $response");
    _mySummary = response.data;
    notifyListeners();
    return _mySummary;
  }

  List<ApplicationsSummary>? get pendingSummaries => _summary;

  List<ApplicationsSummary>? get mySummaries => _mySummary;

  Future<void> approveLoanApplication(int applicationId, String? comment) async {
    notifyListeners();
    try {
      final response = await wfRepository.approveLoanApplication(applicationId, comment);
      debugPrint('3. Repository returned');
      debugPrint('4. approveLoanApplication response: $response');
    } catch (e, stackTrace) {
      debugPrint('5. APPROVAL ERROR: $e');
      debugPrint('STACKTRACE: $stackTrace');
      rethrow;
    }
  }

  Future<void> declineLoanApplication(int applicationId, String comment) async {
    notifyListeners();
    final response = await wfRepository.declineLoanApplication(applicationId, comment);
    print("declineLoanApplication: $response");
  }

  Future<void> returnLoanApplication(int applicationId, String comment) async {
    notifyListeners();
    final response = await wfRepository.returnLoanApplication(applicationId, comment);
    print("declineLoanApplication: $response");
  }
}
