class LoanTimeline {
  final int id;
  final String action;
  final int actionBy;
  final String actionByName;
  final String remarks;
  final DateTime? actionDate;

  LoanTimeline({
    required this.id,
    required this.action,
    required this.actionBy,
    required this.actionByName,
    required this.remarks,
    required this.actionDate,
  });

  factory LoanTimeline.fromJson(Map<String, dynamic> json) {
    return LoanTimeline(
      id: json['id'] ?? 0,
      action: json['action'] ?? '',
      actionBy: json['actionBy'] ?? 0,
      actionByName: json['actionByName'] ?? '',
      remarks: json['remarks'] ?? '',
      actionDate: json['actionDate'] != null
          ? DateTime.tryParse(json['actionDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'action': action,
      'actionBy': actionBy,
      'actionByName': actionByName,
      'remarks': remarks,
      'actionDate': actionDate?.toIso8601String(),
    };
  }
}