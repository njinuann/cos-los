import '../../features/customer/models/customer.dart';

class Search{
  List<Customer> customers;
  String serviceType;

  Search({required this.customers, required this.serviceType});
}