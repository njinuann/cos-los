import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/core/encryption/encryption.dart';
import 'package:nawiriapp/features/products/model/product.dart';
import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/features/customer/models/account.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:nawiriapp/features/customer/models/loan_account.dart';

class CustomerService {
  final ApiClient apiClient;

  CustomerService({required this.apiClient});

  /* search for a customer */
  Future<Map<String, dynamic>> queryCustomer(String searchTerm) async {
      final response = await apiClient.get('/customers/search?searchTerm=$searchTerm');
      return response;
  }

  /* search for a customer loan applications */
  Future<Map<String, dynamic>> queryCustomerApplications(String customerNumber) async {
    final response = await apiClient.post('/loan-origination/search', body: {
      'customerNumber':customerNumber
    });
    print('response after: $response');
    return response;
  }
}