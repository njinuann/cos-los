import 'loan_schedule.dart';

class SimulationResponse {
  String productCode;
  String termCode;
  int termValue;
  double interestRate;
  List<LoanSchedule> schedule;

  SimulationResponse({required this.productCode,required this.termCode,required this.termValue,
    required this.interestRate,required this.schedule});

  factory SimulationResponse.fromJson(Map<String, dynamic> json) {
    return SimulationResponse(
      productCode: json['productCode'] ?? '',
      termCode: json['termCode'] ?? '',
      termValue: json['termValue'] ?? 0,
      interestRate: (json['interestRate'] ?? 0).toDouble(),
      schedule: (json['schedule'] as List<dynamic>? ?? [])
          .map((item) => LoanSchedule.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}