import 'package:flutter/material.dart';
import 'package:nawiriapp/features/documents/data/document_repository.dart';
import 'package:nawiriapp/features/documents/model/add_document_request.dart';

class DocumentProvider extends ChangeNotifier {
  final DocumentRepository documentRepository;

  DocumentProvider({required this.documentRepository});

  Future<String> addDocument(AddDocumentRequest request, int applicationId) async {
    notifyListeners();
    return await documentRepository.addDocument(request, applicationId);
  }
}