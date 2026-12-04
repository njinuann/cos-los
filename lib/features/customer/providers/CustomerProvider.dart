import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/features/customer/data/customer_repository.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:nawiriapp/features/loans/eligibility/models/eligibility_check_params.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';

class CustomerProvider extends ChangeNotifier {
  final CustomerRepository customerRepository;

  CustomerProvider({required this.customerRepository});

  List<Customer>? customers;
  Customer? _selectedCustomer;
  List<ApplicationsSummary> _summaries = [];


  Future<List<Customer>?> queryCustomer(String searchParams) async {
    final response = await customerRepository.queryCustomer(searchParams);
    customers = response;
    notifyListeners();
    return customers;
  }

  Future<List<ApplicationsSummary>?> queryCustomerApplications(String customerNumber) async {
    final response = await customerRepository.queryCustomerApplications(customerNumber);
    _summaries = response;
    notifyListeners();
    return _summaries;
  }

  void selectCustomer(Customer customer) {
    _selectedCustomer = customer;
    notifyListeners();
  }

  void clearSelection() {
    _selectedCustomer = null;
    _summaries = [];
    notifyListeners();
  }

  EligibilityCheckParams? get eligibilityParams => _selectedCustomer!.eligibilityCheckParams;
  Customer? get selectedCustomer => _selectedCustomer;
  List<ApplicationsSummary> get summaries => _summaries;

}