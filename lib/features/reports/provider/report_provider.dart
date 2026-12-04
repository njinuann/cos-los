import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/features/reports/data/report_repository.dart';
import 'package:nawiriapp/features/reports/models/loan_report.dart';

class ReportProvider extends ChangeNotifier {
  final ReportRepository reportRepository;

  ReportProvider({required this.reportRepository});

  Future<List<LoanReport>> getPendingReports() async {
    return await reportRepository.getPendingReports();
  }

  Future<List<LoanReport>> getApprovedReports() async {
    return await reportRepository.getApprovedReports();
  }

  Future<List<LoanReport>> getDisbursedReports() async {
    return await reportRepository.getDisbursedReports();
  }

  Future<List<LoanReport>> getRejectedReports() async {
    return await reportRepository.getRejectedReports();
  }
}