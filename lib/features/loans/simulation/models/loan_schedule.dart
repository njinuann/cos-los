class LoanSchedule{
  int sequence;
  double paymentAmount;
  double principalRepayment;
  double interest;
  String scheduleDate;

  LoanSchedule({required this.sequence,required this.paymentAmount,required this.principalRepayment,
    required this.interest,required this.scheduleDate});

  factory LoanSchedule.fromJson(Map<String, dynamic> json) {
    return LoanSchedule(
      sequence: json['sequence'] ?? 0,
      paymentAmount: (json['paymentAmount'] ?? 0).toDouble(),
      principalRepayment: (json['principalRepayment'] ?? 0).toDouble(),
      interest: (json['interest'] ?? 0).toDouble(),
      scheduleDate: json['scheduleDate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sequence': sequence,
      'paymentAmount': paymentAmount,
      'principalRepayment': principalRepayment,
      'interest': interest,
      'scheduleDate': scheduleDate,
    };
  }
}