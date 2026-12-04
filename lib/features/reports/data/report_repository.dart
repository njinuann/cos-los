import 'package:nawiriapp/features/reports/data/report_service.dart';
import 'package:nawiriapp/features/reports/models/loan_report.dart';

class ReportRepository {
  final ReportService reportService;

  ReportRepository({required this.reportService});

  Future<List<LoanReport>> getPendingReports() async {
    return await reportService.getPendingReports();
  }

  Future<List<LoanReport>> getApprovedReports() async {
    return await reportService.getApprovedReports();
  }

  Future<List<LoanReport>> getDisbursedReports() async {
    return await reportService.getDisbursedReports();
  }

  Future<List<LoanReport>> getRejectedReports() async {
    return await reportService.getRejectedReports();
  }

}