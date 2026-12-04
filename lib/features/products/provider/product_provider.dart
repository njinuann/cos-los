import 'package:flutter/material.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/products/data/product_repository.dart';
import 'package:nawiriapp/features/products/model/loan_product.dart';

class ProductProvider extends ChangeNotifier {
  List<LoanProduct>? _loanProducts;
  List<LoanProduct> _filteredLoanProducts = [];
  LoanProduct? _selectedLoanProduct;
  ProductRepository productRepository;

  ProductProvider({required this.productRepository});

  Future<void> loadLoanProducts() async {
    _loanProducts = await productRepository.queryLoanProducts();
    notifyListeners();
  }

  void selectLoanProduct(String productCode) {
    _selectedLoanProduct = loanProducts.firstWhere((product) => product.productCode == productCode);
    notifyListeners();
  }

  void filterLoanProducts(String creditTypeId) {
    _filteredLoanProducts = loanProducts.where((product) => product.creditTypeId == creditTypeId).toList();
    notifyListeners();
  }

  List<LoanProduct> get loanProducts => _loanProducts ?? [];

  List<LoanProduct> get filteredLoanProducts => _filteredLoanProducts;

  LoanProduct? get selectedLoanProduct => _selectedLoanProduct;


  void clearSelection() {
    _loanProducts = null;
    _selectedLoanProduct = null;
    _filteredLoanProducts = [];
    notifyListeners();
  }
}