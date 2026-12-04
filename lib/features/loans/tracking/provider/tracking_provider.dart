import 'package:flutter/foundation.dart';
import 'package:nawiriapp/features/loans/tracking/data/tracking_repository.dart';
import 'package:nawiriapp/features/loans/tracking/models/loan_timeline.dart';

class TrackingProvider extends ChangeNotifier {
  final TrackingRepository trackingRepository;
  List<LoanTimeline> _loanTimelines = [];

  TrackingProvider({required this.trackingRepository});

  Future<void> queryLoanTimeline(applicationId) async {
    _loanTimelines = await trackingRepository.queryLoanTimeline(applicationId);
    notifyListeners();
  }

  List<LoanTimeline> get loanTimelines => _loanTimelines;


}