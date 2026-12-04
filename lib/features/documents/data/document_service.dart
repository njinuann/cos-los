import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/features/documents/model/add_document_request.dart';

class DocumentService {
  final ApiClient apiClient;

  DocumentService({required this.apiClient});

  Future<Map<String,dynamic>> addDocument(AddDocumentRequest request,int applicationId) async {
   return await apiClient.post('/loans/$applicationId/documents',body: request.toJson());
  }
}