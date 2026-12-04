import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/features/loans/collateral/data/collateral_repository.dart';
import 'package:nawiriapp/features/loans/collateral/models/collateral.dart';

class CollateralProvider extends ChangeNotifier{
  final CollateralRepository collateralRepository;

  CollateralProvider({required this.collateralRepository});

  Future<Map<String,dynamic>> createCollateral(Collateral collateral) async {
   final response = await collateralRepository.createCollateral(collateral);
   if (response['success'] == true) {
     return response;
   }

   throw Exception(response['message'] ?? 'Failed to create collateral');
  }
}