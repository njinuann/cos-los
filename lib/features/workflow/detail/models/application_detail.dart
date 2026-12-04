class ApplicationDetail {
  final int applicationId;
  final int cbsApplicationId;
  final String referenceNumber;
  final String customerNumber;
  final String customerName;
  final String mobileNumber;
  final String idNumber;

  final int productId;
  final String productName;
  final double loanAmount;
  final double interestRate;
  final int repaymentPeriod; // months

  final String status;
  final String statusMessage;
  final String cbsApplicationNumber;
  final String? loanAccountNumber; // only populated once disbursed
  final String workflowReference;

  final DateTime createdDate;
  final DateTime lastUpdatedDate;

  final List<DocumentRef> documents;
  final List<ReviewComment> timeline;

  ApplicationDetail({
    required this.applicationId,
    required this.cbsApplicationId,
    required this.referenceNumber,
    required this.customerNumber,
    required this.customerName,
    required this.mobileNumber,
    required this.idNumber,
    required this.productId,
    required this.productName,
    required this.loanAmount,
    required this.interestRate,
    required this.repaymentPeriod,
    required this.status,
    required this.statusMessage,
    required this.cbsApplicationNumber,
    this.loanAccountNumber,
    required this.workflowReference,
    required this.createdDate,
    required this.lastUpdatedDate,
    this.documents = const [],
    this.timeline = const [],
  });

  factory ApplicationDetail.fromJson(Map<String, dynamic> json) {
    return ApplicationDetail(
      applicationId: json['applicationId'] as int? ?? 0,
      cbsApplicationId: json['cbsApplicationId'] as int? ?? 0,
      referenceNumber: json['referenceNumber'] as String? ?? '',
      customerNumber: json['customerNumber'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      mobileNumber: json['mobileNumber'] as String? ?? '',
      idNumber: json['idNumber'] as String? ?? '',
      productId: json['productId'] as int? ?? 0,
      productName: json['productName'] as String? ?? '',
      loanAmount: (json['loanAmount'] as num?)?.toDouble() ?? 0.0,
      interestRate: (json['interestRate'] as num?)?.toDouble() ?? 0.0,
      repaymentPeriod: json['repaymentPeriod'] as int? ?? 0,
      status: json['status'] as String? ?? 'UNKNOWN',
      statusMessage: json['statusMessage'] as String? ?? '',
      cbsApplicationNumber: json['cbsApplicationNumber'] as String? ?? '',
      loanAccountNumber: json['loanAccountNumber'] as String?,
      workflowReference: json['workflowReference'] as String? ?? '',
      createdDate: DateTime.tryParse(json['createdDate'] as String? ?? '') ?? DateTime.now(),
      lastUpdatedDate: DateTime.tryParse(json['lastUpdatedDate'] as String? ?? '') ?? DateTime.now(),
      documents: (json['documents'] as List<dynamic>? ?? [])
          .map((e) => DocumentRef.fromJson(e as Map<String, dynamic>))
          .toList(),
      timeline: (json['timeline'] as List<dynamic>? ?? [])
          .map((e) => ReviewComment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  String toString() {
    return 'ApplicationDetail{applicationId: $applicationId, cbsApplicationId: $cbsApplicationId, referenceNumber: $referenceNumber, customerNumber: $customerNumber, customerName: $customerName, mobileNumber: $mobileNumber, idNumber: $idNumber, productId: $productId, productName: $productName, loanAmount: $loanAmount, interestRate: $interestRate, repaymentPeriod: $repaymentPeriod, status: $status, statusMessage: $statusMessage, cbsApplicationNumber: $cbsApplicationNumber, loanAccountNumber: $loanAccountNumber, workflowReference: $workflowReference, createdDate: $createdDate, lastUpdatedDate: $lastUpdatedDate, documents: $documents, timeline: $timeline}';
  }
}

class DocumentRef {
  final int id;
  final int applicationId;
  final String documentType;
  final String documentDescription;
  final String documentReference;
  final String documentExtension;
  final String status;
  final String? issueDate;
  final String? receivedDate;
  final String? documentBinaryType;

  DocumentRef({
    required this.id,
    required this.applicationId,
    required this.documentType,
    required this.documentDescription,
    required this.documentReference,
    required this.documentExtension,
    required this.status,
    this.issueDate,
    this.receivedDate,
    this.documentBinaryType,
  });

  factory DocumentRef.fromJson(Map<String, dynamic> json) {
    return DocumentRef(
      id: json['id'] as int? ?? 0,
      applicationId: json['applicationId'] as int? ?? 0,
      documentType: json['documentType'] as String? ?? '',
      documentDescription: json['documentDescription'] as String? ?? '',
      documentReference: json['documentReference'] as String? ?? '',
      documentExtension: json['documentExtension'] as String? ?? '',
      status: json['status'] as String? ?? '',
      issueDate: json['issueDate'] as String?,
      receivedDate: json['receivedDate'] as String?,
      documentBinaryType: json['documentBinaryType'] as String?,
    );
  }
}

class ReviewComment {
  final int id;
  final String action; // e.g. REVIEWED, APPROVED, DECLINED, SUBMITTED
  final int actionBy;
  final String actionByName;
  final String remarks;
  final DateTime actionDate;

  ReviewComment({
    required this.id,
    required this.action,
    required this.actionBy,
    required this.actionByName,
    required this.remarks,
    required this.actionDate,
  });

  factory ReviewComment.fromJson(Map<String, dynamic> json) {
    return ReviewComment(
      id: json['id'] as int? ?? 0,
      action: json['action'] as String? ?? '',
      actionBy: json['actionBy'] as int? ?? 0,
      actionByName: json['actionByName'] as String? ?? '',
      remarks: json['remarks'] as String? ?? '',
      actionDate: DateTime.tryParse(json['actionDate'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
