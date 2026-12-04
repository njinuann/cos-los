import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';

class WfSearchResponse {
  final bool success;
  final String message;
  final List<ApplicationsSummary> data;

  WfSearchResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory WfSearchResponse.fromJson(Map<String, dynamic> json) {
    return WfSearchResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => ApplicationsSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}