import 'package:nawiriapp/core/network/api_client.dart';

class ProductService{
final ApiClient apiClient;

ProductService({required this.apiClient});

Future<Map<String, dynamic>> queryLoanProducts() async {
  final response = await apiClient.get('/loan-products');
  print("loan products $response['data']");
  return response;
}
}