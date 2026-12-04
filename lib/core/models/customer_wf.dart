class CustomerWF {
  String nationalId;
  String workflowId;
  String title;
  String lastName;
  String firstName;
  String status;
  String buName;
  String loanOfficer;

  CustomerWF(
      {required this.nationalId,
      required this.workflowId,
      required this.title,
      required this.lastName,
      required this.firstName,
      required this.status,
        required this.buName,
        required this.loanOfficer
      });

  factory CustomerWF.fromJson(Map<String, dynamic> json) {
    var recSt = json['REC_ST'];
    print("Status code: REC_ST:  $recSt");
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
    return CustomerWF(
      nationalId: json['NATIONAL_ID'] ?? "",
      workflowId: json['WORKFLOW_ID'] ?? "",
      title: json['TITLE'] ?? "",
      lastName: json['LAST_NAME'] ?? "",
      firstName: json['FIRST_NAME'] ?? "",
      status: status,
      buName: json['BU_NAME'] ?? "",
      loanOfficer: json['LOAN_OFFICER']
    );
  }
}
