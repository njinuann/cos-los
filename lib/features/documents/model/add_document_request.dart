class AddDocumentRequest {
  final int? id;
  final int? applicationId;
  final String documentType;
  final int? documentTypeId;
  final String documentDescription;
  final String documentReference;
  final String issueDate;
  final String receivedDate;
  final String documentBinaryType;
  final String documentExtension;
  final String status;
  final String binaryDocument;
  final String? fileName;
  final int? uploadedBy;
  final DateTime? uploadedDate;
  final DateTime? lastUpdatedDate;
  final String? remarks;
  final String? mimeType;

  AddDocumentRequest({
     this.id,
     this.applicationId,
    required this.documentType,
    this.documentTypeId,
    required this.documentDescription,
    required this.documentReference,
    required this.issueDate,
    required this.receivedDate,
    required this.documentBinaryType,
    required this.documentExtension,
    required this.status,
    required this.binaryDocument,
    this.fileName,
    this.uploadedBy,
    this.uploadedDate,
    this.lastUpdatedDate,
    this.remarks,
    this.mimeType,
  });

  factory AddDocumentRequest.fromJson(Map<String, dynamic> json) {
    return AddDocumentRequest(
      id: json['id'] ?? 0,
      applicationId: json['applicationId'] ?? 0,
      documentType: json['documentType'] ?? '',
      documentTypeId: json['documentTypeId'],
      documentDescription: json['documentDescription'] ?? '',
      documentReference: json['documentReference'] ?? '',
      issueDate: json['issueDate'] ?? '',
      receivedDate: json['receivedDate'] ?? '',
      documentBinaryType: json['documentBinaryType'] ?? '',
      documentExtension: json['documentExtension'] ?? '',
      status: json['status'] ?? '',
      binaryDocument: json['binaryDocument'] ?? '',
      fileName: json['fileName'],
      uploadedBy: json['uploadedBy'],
      uploadedDate: json['uploadedDate'] != null
          ? DateTime.tryParse(json['uploadedDate'].toString())
          : null,
      lastUpdatedDate: json['lastUpdatedDate'] != null
          ? DateTime.tryParse(json['lastUpdatedDate'].toString())
          : null,
      remarks: json['remarks'],
      mimeType: json['mimeType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'applicationId': applicationId,
      'documentType': documentType,
      'documentTypeId': documentTypeId,
      'documentDescription': documentDescription,
      'documentReference': documentReference,
      'issueDate': issueDate,
      'receivedDate': receivedDate,
      'documentBinaryType': documentBinaryType,
      'documentExtension': documentExtension,
      'status': status,
      'binaryDocument': binaryDocument,
      'fileName': fileName,
      'uploadedBy': uploadedBy,
      'uploadedDate': uploadedDate?.toIso8601String(),
      'lastUpdatedDate': lastUpdatedDate?.toIso8601String(),
      'remarks': remarks,
      'mimeType': mimeType,
    };
  }
}