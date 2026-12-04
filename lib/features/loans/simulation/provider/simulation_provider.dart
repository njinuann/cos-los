import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/core/network/network_exceptions.dart';
import 'package:nawiriapp/features/loans/simulation/data/simulation_repository.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_request.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_response.dart';

class SimulationProvider extends ChangeNotifier{
  final SimulationRepository simulationRepository;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  SimulationResponse? simulation;
  SimulationProvider({required this.simulationRepository});

  Future<void> queryLoanSimulation(SimulationRequest simulationRequest) async {
    _errorMessage = null;

    notifyListeners();
    try {
      simulation =
      await simulationRepository.queryLoanSimulation(simulationRequest);
    } catch (e) {
      String errorMessage;
      if (e is UnknownNetworkException) {
        try {
          final jsonStart = e.message.indexOf('{');
          if (jsonStart != -1) {
            final jsonStr = e.message.substring(jsonStart);
            final json = jsonDecode(jsonStr);
            errorMessage = json['message'] ?? e.message;
          } else {
            errorMessage = e.message;
          }
        } catch (_) {
          errorMessage = e.message;
        }
      } else if (e is ForbiddenException) {
        errorMessage = e.message;
      }else if(e is NetworkException){
        errorMessage = e.message;
      } else {
        errorMessage = e.toString();
      }
      rethrow;
  } finally {
    notifyListeners();
  }

  }

  void clearSelection() {
    simulation = null;
    notifyListeners();
  }
}