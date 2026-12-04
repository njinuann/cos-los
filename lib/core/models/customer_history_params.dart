import 'package:nawiriapp/features/customer/models/loan_account.dart';



class CustomerHistoryParams{
  String customerId;
  LoanAccount loanAccount;

  CustomerHistoryParams({required this.customerId, required this.loanAccount});
}