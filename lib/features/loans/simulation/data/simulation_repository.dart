import 'package:nawiriapp/features/loans/simulation/models/loan_schedule.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_response.dart';
import 'package:nawiriapp/features/loans/simulation/data/simulation_service.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_request.dart';

class SimulationRepository {
 final SimulationService simulationService;

 SimulationRepository({required this.simulationService});

 Future<SimulationResponse> queryLoanSimulation(SimulationRequest simulationRequest) async {
   final response = await simulationService.queryLoanSimulation(simulationRequest);
   return SimulationResponse.fromJson(response);
 }
}