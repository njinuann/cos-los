import 'package:nawiriapp/features/loans/collateral/data/collateral_service.dart';
import 'package:nawiriapp/features/loans/collateral/models/collateral.dart';

class CollateralRepository {
  final CollateralService collateralService;

  CollateralRepository({required this.collateralService});

  Future<Map<String,dynamic>> createCollateral(Collateral collateral) async {
    final response = await collateralService.createCollateral(collateral);

    if (response['success'] == true) {
      return response;
    }

    throw Exception(response['message'] ?? 'Failed to create collateral');
  }
}