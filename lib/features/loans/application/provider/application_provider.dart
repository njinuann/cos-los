import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_response.dart';
import 'package:nawiriapp/features/loans/application/data/application_repository.dart';
import 'package:nawiriapp/features/loans/application/models/application_dropdows.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/loans/application/models/loan_application.dart';
import 'package:nawiriapp/features/loans/application/models/loan_application_response.dart';

class ApplicationProvider extends ChangeNotifier {
  ApplicationRepository applicationRepository;
  ApplicationDropdowns? _applicationDropdowns;
  LoanApplication application = LoanApplication();
  LoanApplicationResponse? loanApplicationResponse;

  ApplicationProvider({required this.applicationRepository});

  Future<void> queryInitialData() async {
    _applicationDropdowns = await applicationRepository.queryInitialData();
    notifyListeners();
  }

  Future<LoanApplicationResponse?> createLoanApplication(LoanApplication application) async {
    loanApplicationResponse = await applicationRepository.createLoanApplication(application);
    notifyListeners();
    return loanApplicationResponse;
  }

  void resetApplication() {
    application = LoanApplication();
    loanApplicationResponse = null;
    notifyListeners();
  }

   void clearSelection() {
    application = LoanApplication();
    notifyListeners();
  }

  ApplicationDropdowns? get dropdowns => _applicationDropdowns;
}