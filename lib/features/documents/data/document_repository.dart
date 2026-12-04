import 'package:nawiriapp/features/documents/data/document_service.dart';
import 'package:nawiriapp/features/documents/model/add_document_request.dart';

class DocumentRepository {
  final DocumentService documentService;

  DocumentRepository({required this.documentService});

  Future<String> addDocument (AddDocumentRequest request , int applicationId) async {
   final response = await documentService.addDocument(request, applicationId);
   if(response['success'] == true){
     return response['message'];
   }
   throw Exception(response['message'] ?? 'Failed to add document data');
  }
}