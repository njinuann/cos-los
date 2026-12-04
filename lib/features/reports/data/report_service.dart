import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/features/reports/models/loan_report.dart';

class ReportService {
  final ApiClient apiClient;

  ReportService({required this.apiClient});

  Future<List<LoanReport>> getPendingReports() async {
    return _getReports('/reports/pending');
  }

  Future<List<LoanReport>> getApprovedReports() async {
    return _getReports('/reports/approved');
  }

  Future<List<LoanReport>> getDisbursedReports() async {
    return _getReports('/reports/disbursed');
  }

  Future<List<LoanReport>> getRejectedReports() async {
    return _getReports('/reports/rejected');
  }

  Future<List<LoanReport>> _getReports(String endpoint) async {
    final response = await apiClient.get(endpoint);

    final List<dynamic> data = response['data'] ?? [];

    return data
        .map((json) => LoanReport.fromJson(json))
        .toList();
  }
}