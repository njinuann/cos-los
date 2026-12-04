class Transaction {
  final String amount;
  final String description;
  final String date;
  final String receipt_no;
  final String journal_id;

  Transaction({
    required this.amount,
    required this.description,
    required this.date,
    required this.receipt_no,
    required this.journal_id,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      amount: json['TRAN_AMT'],
      description: json['DESCRIPTION'],
      date: json['DATE_TIME'],
      receipt_no: json['RECEIPT_NO'],
      journal_id: json['JOURNAL_ID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TRAN_AMT': amount,
      'DESCRIPTION': description,
      'DATE_TIME': date,
      'RECEIPT_NO': receipt_no,
      'JOURNAL_ID': journal_id,
    };
  }
}
