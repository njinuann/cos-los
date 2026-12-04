import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_request.dart';

class SimulationService {
  final ApiClient apiClient;

  SimulationService({required this.apiClient});

  Future<Map<String,dynamic>> queryLoanSimulation(SimulationRequest simulationRequest) async {
    final response = await apiClient.post('/calculator/simulate',body: simulationRequest.toJson());
    return response;
  }
}