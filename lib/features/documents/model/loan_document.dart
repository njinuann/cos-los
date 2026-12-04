class LoanDocument {
  String documentType;
  String documentDescription;
  String documentReference;
  String issueDate;
  String receivedDate;
  String documentBinaryType;
  String documentExtension;
  String status;
  String binaryDocument;

  LoanDocument({
    this.documentType = '',
    this.documentDescription = '',
    this.documentReference = '',
    this.issueDate = '',
    this.receivedDate = '',
    this.documentBinaryType = '',
    this.documentExtension = '',
    this.status = '',
    this.binaryDocument = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'documentType': documentType,
      'documentDescription': documentDescription,
      'documentReference': documentReference,
      'issueDate': issueDate,
      'receivedDate': receivedDate,
      'documentBinaryType': documentBinaryType,
      'documentExtension': documentExtension,
      'status': status,
      'binaryDocument': binaryDocument,
    };
  }

  @override
  String toString() {
    return 'LoanDocument{documentType: $documentType, documentDescription: $documentDescription, documentReference: $documentReference, issueDate: $issueDate, receivedDate: $receivedDate, documentBinaryType: $documentBinaryType, documentExtension: $documentExtension, status: $status, binaryDocument: $binaryDocument}';
  }
}