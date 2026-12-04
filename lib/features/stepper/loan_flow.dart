import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';

class LoanFlow {

  static const Map<LoanJourney, List<LoanStep>> journeys = {

    LoanJourney.application: [

      LoanStep.customer,
      LoanStep.creditType,
      LoanStep.product,
      LoanStep.eligibility,
      LoanStep.amount,
      // LoanStep.collateral,
      LoanStep.documents,
      LoanStep.confirmation,

    ],

    LoanJourney.simulation: [
      LoanStep.customer,
      LoanStep.creditType,
      LoanStep.product,
      LoanStep.eligibility,
      LoanStep.amount,
      LoanStep.simulation,
    ],

    LoanJourney.enquiry: [
      LoanStep.customer,
      LoanStep.enquiry,
    ],

    LoanJourney.tracking:[
      
      LoanStep.customer,
      LoanStep.applications,
      LoanStep.timeline,
    ],

    LoanJourney.document:[

      LoanStep.customer,
      LoanStep.applications,
      LoanStep.documents,
    ],

    LoanJourney.collateral: [

      LoanStep.customer,
      LoanStep.collateral,
    ],

  };

  static List<LoanStep> steps(LoanJourney journey) => journeys[journey]!;

}