

import 'package:nawiriapp/features/products/data/product_service.dart';
import 'package:nawiriapp/features/products/model/loan_product.dart';

class ProductRepository {
  ProductService productService;

  ProductRepository({required this.productService});

  Future<List<LoanProduct>> queryLoanProducts() async {
   final response = await productService.queryLoanProducts();
    final data = response['data'] as List? ?? [];

   return data.map((e) => LoanProduct.fromJson(e as Map<String, dynamic>)).toList();
  }
}