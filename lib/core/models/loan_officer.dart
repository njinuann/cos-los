class LoanOfficer {
  final String loginId;
  final String name;

  LoanOfficer({required this.loginId, required this.name});

  factory LoanOfficer.fromJson(Map<String, dynamic> json) {
    return LoanOfficer(
      loginId: json['LOGIN_ID']?.toString() ?? '',
      name: json['NAME']?.toString() ?? '',
    );
  }
}
