import 'package:nawiriapp/features/customer/data/customer_service.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';

class CustomerRepository {
  final CustomerService customerService;

  CustomerRepository({required this.customerService});

  Future<List<Customer>> queryCustomer(String searchTerm) async{
    try {
      final response = await customerService.queryCustomer(searchTerm);
      if (!(response['success'] as bool? ?? false)) {
        return [];
      }

      final data = response['data'] as List? ?? [];

      return data
          .map((e) => Customer.fromJson(e as Map<String, dynamic>))
          .toList();
    } on Exception catch (_, exce) {
  throw Exception(exce);
  }
  }

  Future<List<ApplicationsSummary>> queryCustomerApplications(String customerNumber) async {
    try {
      final response = await customerService.queryCustomerApplications(
          customerNumber);
      final List<dynamic> data = response['data'] ?? [];
      return data.map((e) => ApplicationsSummary.fromJson(e)).toList();
    }catch(e){
      print("exception occurred $e");
      rethrow;
    }
  }
}