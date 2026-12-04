import 'package:nawiriapp/features/workflow/detail/data/detail_service.dart';
import 'package:nawiriapp/features/workflow/detail/models/application_detail.dart';
import 'package:nawiriapp/features/workflow/documents/models/detail_document.dart';

class DetailRepository {
  final DetailService detailService;

  DetailRepository({required this.detailService});

  Future<ApplicationDetail> queryDetailService(int applicationId) async {
    final response = await detailService.queryDetailService(applicationId);
    final data = response['data'] ?? {};
    return ApplicationDetail.fromJson(data);
  }

  Future<List<DetailsDocument>> queryDocuments(int applicationId) async {
    final response = await detailService.queryDocuments(applicationId);
    final List<dynamic> data = response['data'] ?? {};
    return data.map((json) => DetailsDocument.fromJson(json)).toList();
  }
}