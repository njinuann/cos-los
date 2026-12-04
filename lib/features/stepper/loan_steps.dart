import 'dart:ffi';

enum LoanStep {
  customer,
  enquiry,
  creditType,
  product,
  eligibility,
  simulation,
  amount,
  collateral,
  documents,
  confirmation,
  applications,
  timeline,
}

extension LoanStepTitle on LoanStep {

  String get title {
    switch (this) {

      case LoanStep.customer:
        return "Customer";

      case LoanStep.creditType:
        return "Credit Type";

      case LoanStep.product:
        return "Product";

      case LoanStep.eligibility:
        return "Eligibility";

      case LoanStep.amount:
        return "Amount";

      case LoanStep.collateral:
        return "Collateral";

      case LoanStep.documents:
        return "Documents";

      case LoanStep.simulation:
        return "Simulation";

      case LoanStep.enquiry:
        return "Loan Enquiry";

      case LoanStep.confirmation:
        return "Confirmation";

      case LoanStep.applications:
        return "Applications";

      case LoanStep.timeline:
        return "Loan Timeline";
    }
  }
}