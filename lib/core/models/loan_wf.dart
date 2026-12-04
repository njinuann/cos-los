class LoanWF {
  String productCode;
  String buName;
  String termCode;
  String amount;
  String workFlowId;
  String termValue;
  String description;
  String status;
  String name;
  String phoneNumber;
  String customerNo;
  String customerIdNo;
  String action;

  LoanWF(
      {required this.productCode,
      required this.workFlowId,
        required this.buName,
      required this.termValue,
      required this.termCode,
      required this.description,
      required this.status,
      required this.amount,
      required this.phoneNumber,
      required this.name,
      required this.customerNo,
      required this.customerIdNo,
      required this.action});

  factory LoanWF.fromJson(Map<String, dynamic> json) {
    var recSt = json['REC_ST'];
    String status;
    switch (recSt) {
      case "S":
        {
          status = "SUBMITTED";
        }
        break;

      case "N":
        {
          status = "SANCTIONED";
        }
        break;

      case "Z":
        {
          status = "AUTHORIZED";
        }
        break;

      case "A":
        {
          status = "APPROVED";
        }
        break;

      case "R":
        {
          status = "RTO";
        }
        break;

      default:
        {
          status = "DECLINED";
        }
        break;
    }
    print("Status $status");
    return LoanWF(
        productCode: json['LOAN_PRODUCT_CODE'] ?? "",
        workFlowId: json['WORKFLOW_ID'] ?? "",
        amount: json['TRAN_AMOUNT'] ?? "",
        termCode: json['TERM_CODE'] ?? "",
        termValue: json['TERM_VALUE'] ?? "",
        status: status,
        description: json['DESCRIPTION'],
        phoneNumber: json['CUSTOMER_PHONE'],
        name: json['CUSTOMER_NAME'],
        customerNo: json['CUSTOMER_NO'],
        customerIdNo: json['NATIONAL_ID'],
        action:json['ACTION'] ?? '',
        buName: json['BU_NAME'] ?? 'Not recorded');
  }
}
