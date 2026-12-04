import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/features/loans/collateral/models/collateral.dart';

class CollateralService {
  final ApiClient apiClient;

  CollateralService({required this.apiClient});

  Future<Map<String,dynamic>> createCollateral(Collateral collateral){
    return apiClient.post('collateral',body: {
      'collateral':collateral,
    });
  }
}