import 'package:nawiriapp/features/loans/tracking/data/tracking_service.dart';
import 'package:nawiriapp/features/loans/tracking/models/loan_timeline.dart';

class TrackingRepository {
  final TrackingService trackingService;

  TrackingRepository({required this.trackingService});

  Future<List<LoanTimeline>> queryLoanTimeline(int applicationId) async {
    final response = await  trackingService.queryLoanTimeline(applicationId);
    final List<dynamic> data = response['data'] ?? {};
    return data.map((json) => LoanTimeline.fromJson(json)).toList();
  }
}