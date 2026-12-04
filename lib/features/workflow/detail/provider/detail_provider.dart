import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/features/workflow/detail/data/detail_repository.dart';
import 'package:nawiriapp/features/workflow/detail/models/application_detail.dart';
import 'package:nawiriapp/features/workflow/documents/models/detail_document.dart';

class DetailProvider extends ChangeNotifier {
  final DetailRepository detailRepository;

  ApplicationDetail? detail;
  List<DetailsDocument> documents = [];

  bool isLoading = false;
  String? error;

  DetailProvider({required this.detailRepository});

  Future<void> queryDetailService(int applicationId) async {
    isLoading = true;
    error = null;
    detail = null;
    notifyListeners();
    try{
      documents = await detailRepository.queryDocuments(applicationId);
      detail = await detailRepository.queryDetailService(applicationId);


      print("details: $detail");
      print("documents: $documents");
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  ApplicationDetail? get applicationDetail => detail;
  List<DetailsDocument> get loanDocuments => documents;

}