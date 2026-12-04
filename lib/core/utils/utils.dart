import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:nawiriapp/core/models/app_customer.dart';
import 'package:nawiriapp/core/models/customer_choices.dart';
import 'package:nawiriapp/core/models/customer_wf.dart';
import 'package:nawiriapp/core/models/disbursement_item.dart';
import 'package:nawiriapp/core/models/loan_wf.dart';
import 'package:nawiriapp/core/models/transaction.dart';
import 'package:nawiriapp/core/utils/device_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_holo_date_picker/date_picker.dart';
import 'package:flutter_holo_date_picker/i18n/date_picker_i18n.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:time_picker_spinner_pop_up/time_picker_spinner_pop_up.dart';
import "package:universal_html/html.dart" as html;

import '../../helpers/custom_flat_button.dart';
import '../../screens/main/loans/disbursement_report.dart';
import '../constants/Constants.dart';
import '../encryption/encryption.dart';
import '../../features/customer/models/customer.dart';
import '../models/customer_wf_images.dart';
import '../models/loan_officer.dart';
import '../themes/app_theme.dart';

String formatDate(DateTime? value) {
  return DateFormat("yyyy-MM-dd").format(value!);
}

String formatNumber(dynamic number) {
  if (number == null) return '';

  String numberString;

  // Handle different input types
  if (number is String) {
    numberString = number;
  } else if (number is num) {
    numberString = number.toString();
  } else {
    return number.toString(); // Fallback for other types
  }

  if (numberString.isEmpty) return '';

  // Split into integer and decimal parts
  List<String> parts = numberString.split('.');
  String integerPart = parts[0];
  String decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

  // Remove any existing formatting from the integer part
  String cleanIntegerPart = integerPart.replaceAll(RegExp(r'[^\d]'), '');

  if (cleanIntegerPart.isEmpty) return numberString; // Return original if no digits

  try {
    // Parse to number to handle leading zeros
    final num parsedNumber = num.parse(cleanIntegerPart);
    String formattedIntegerPart = parsedNumber.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
    );
    return formattedIntegerPart + decimalPart;
  } catch (e) {
    return numberString; // Return original if parsing fails
  }
}

// Future<List<Customer>> findCustomer(
//     String selectedSearchType, String searchTerm, String serviceType) async {
//   String? deviceId;
//
//   String tranId = DateTime.now().millisecondsSinceEpoch.toString();
//   if (kIsWeb) {
//     deviceId = "UE1A.230829.030";
//   } else {
//     deviceId = getDeviceIdSync();
//   }
//   String? encryptedId = EICrypt.encrypt(deviceId!);
//   String? encryptedSearchTerm = EICrypt.encrypt(searchTerm);
//   var searchBy = selectedSearchType == "Customer number"
//       ? Constants.SEARCH_BY_CUST_NO
//       : Constants.SEARCH_BY_ID_NO;
//   switch (selectedSearchType) {
//     case 'Phone number':
//       {
//         searchBy = Constants.SEARCH_BY_PHONE_NO;
//         break;
//       }
//     case 'Customer number':
//       {
//         searchBy = Constants.SEARCH_BY_CUST_NO;
//         break;
//       }
//     case 'Id number':
//       {
//         searchBy = Constants.SEARCH_BY_ID_NO;
//         break;
//       }
//   }
//
//   String? encryptedSearchByType = EICrypt.encrypt(searchBy);
//   print("Encrypted id : $encryptedId");
//   var client = http.Client();
//
//   try {
//     var response = await client
//         .post(Uri.parse(Constants.url),
//             headers: {"Content-Type": "application/json"},
//             body: jsonEncode({
//               Constants.OPERATION: Constants.SEARCH_AGENCY_CUSTOMER,
//               Constants.OPERATION_AFTER_CUST_SEARCH: serviceType,
//               Constants.TRAN_ID: tranId,
//               Constants.DEVICE_ID: encryptedId,
//               Constants.SEARCH_BY: encryptedSearchByType,
//               Constants.SEARCH_BY_VALUE: encryptedSearchTerm
//             }))
//         .timeout(const Duration(seconds: 35), onTimeout: () {
//       print("timeout");
//       throw Exception("Please check your internet connection");
//     });
//
//     print(response.statusCode);
//     List<Customer> customers = List.empty();
//     if (response.statusCode != 200) {
//       print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
//       throw Exception("An error occurred while searching for customers.");
//     } else {
//       var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//       var responseCode = decodedResponse['RESPONSE_CODE'] as String;
//       print("Response code : $responseCode");
//       if (responseCode == Constants.XAPI_APPROVED) {
//         var fetchedData = decodedResponse[Constants.CUSTOMERS];
//
//         var parsed = null;
//         if (fetchedData is String) {
//           parsed = jsonDecode(fetchedData).cast<Map<String, dynamic>>();
//         } else {
//           parsed = fetchedData..cast<Map<String, dynamic>>();
//         }
//         var first = parsed[0];
//
//         print(" accounts: ${first[Constants.LOAN_PRODUCT_LIST]}");
//         var accounts = first[Constants.ACCOUNTS];
//         var loanAccounts = first[Constants.LOAN_ACCOUNTS];
//         var loanProducts = first[Constants.LOAN_PRODUCT_LIST];
//         var nextOfKins = first["NEXT_OF_KIN"];
//
//         print("Loan accounts: ${first[Constants.LOAN_ACCOUNTS]}");
//         var address = first["ADDRESS"];
//
//         List<Account> customerAccounts = [];
//         List<LoanAccount> customerLoanAccounts = [];
//         List<LoanProduct> availableLoanProducts = [];
//         List<NextOfKin> customerNextOfKins = [];
//
//         for (var account in accounts) {
//           Account currentAccount = Account(
//               name: account[Constants.PRODUCT_NAME],
//               type: account[Constants.PRODUCT_TYPE],
//               accountNumber: account[Constants.ACCOUNT],
//               isShareAccount: account[Constants.IS_SHARE_ACCOUNT],
//               isDebitAllowed: account[Constants.IS_DEBIT_ALLOWED],
//               availableBalance:
//                   account[Constants.AVAILABLE_BALANCE].toString());
//           customerAccounts.add(currentAccount);
//         }
//
//         for (var loanAccount in loanAccounts) {
//           LoanAccount currentLoanAccount = LoanAccount(
//               name: loanAccount[Constants.PRODUCT_NAME],
//               accountNumber: loanAccount[Constants.ACCOUNT],
//               payOffBalance: loanAccount[Constants.PAY_OFF_BALANCE].toString(),
//               startDate: loanAccount['START_DATE'],
//               maturityDate: loanAccount['MATURITY_DATE'],
//               status: loanAccount['STATUS'],
//               approvedAmount:
//                   loanAccount['APPROVED_AMOUNT']?.toString() ?? '0');
//           customerLoanAccounts.add(currentLoanAccount);
//         }
//
//         for (var loanProduct in loanProducts) {
//           LoanProduct currentLoanProduct = LoanProduct(
//               productCode: loanProduct[Constants.LOAN_PRODUCT_CODE],
//               termCode: loanProduct["TERM_CODE"],
//               termValue: int.parse(loanProduct["TERM_VALUE"]),
//               productDescription: loanProduct[Constants.LOAN_PRODUCT_DESC]);
//           availableLoanProducts.add(currentLoanProduct);
//         }
//         //Next Of Kin Data
//         for (var nextOfKin in nextOfKins) {
//           NextOfKin kin = NextOfKin.fromJson(nextOfKin);
//           print("kin added ${kin.firstName}");
//           customerNextOfKins.add(kin);
//         }
//
//         print("Customer accounts : $customerAccounts");
//         String name = first[Constants.CUSTOMER_NAME];
//         String phone = first[Constants.CUSTOMER_PHONE];
//         String nationalId = first[Constants.CUSTOMER_NATIONAL_ID];
//         String customerNo = first[Constants.CUSTOMER_NO];
//         String microLoanProducts = first["MICRO_LOAN_PRODUCT"];
//         print("Micro Loan Account : $microLoanProducts");
//         MicroLoanProduct microLoanProduct = MicroLoanProduct.fromJson(
//             jsonDecode(first["MICRO_LOAN_PRODUCT"]) as Map<String, dynamic>);
//
//         String lendingValue = first["LENDING_VALUE"].toString();
//
//         List<Map<String, dynamic>> loanProductJsonList = availableLoanProducts
//             .map((loanProduct) => loanProduct.toJson())
//             .toList();
//
//         print("Loan products $loanProductJsonList");
//         String loanProductsJson = json.encode(loanProductJsonList);
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('loanProducts', loanProductsJson);
//         await prefs.setString(
//             'microLoanProduct', jsonEncode(microLoanProduct?.toJson() ?? {}));
//
//         Customer foundCustomer = Customer(
//             homeAddress: address["CUSTOM_LOCATION_1"],
//             businessAddress: address["CUSTOM_LOCATION_2"],
//             businessDescription: address["CUSTOM_LOCATION_3"],
//             name: name,
//             id: customerNo,
//             phoneNumber: phone,
//             nationalId: nationalId,
//             lendingValue: lendingValue,
//             depositAccounts: customerAccounts,
//             loanAccounts: customerLoanAccounts,
//             nextOfKins: customerNextOfKins,
//             loanProducts: availableLoanProducts,
//             customerNumber: customerNo,
//             microLoanProduct: microLoanProduct);
//
//         customers = [foundCustomer];
//         return customers;
//       } else {
//         // WidgetsBinding.instance!.addPostFrameCallback((_) async {
//         //   //Navigator.of(context).pop();
//         //   showDialog(
//         //     context: context,
//         //     barrierDismissible: false,
//         //     builder: (context) =>
//         //         AlertDialog(
//         //           elevation: 6,
//         //           title: const Text('Error',textAlign: TextAlign.center,),
//         //
//         //           contentPadding: const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//         //           content: Container(
//         //             width: MediaQuery.of(context).size.width * .6,
//         //             child: Column(
//         //               mainAxisAlignment: MainAxisAlignment.center,
//         //               mainAxisSize: MainAxisSize.min,
//         //               children: [
//         //                 Text(decodedResponse['RESPONSE_MSG'] as String,),
//         //                 const SizedBox(height: 10,),
//         //
//         //               ],
//         //             ),
//         //           ),
//         //           actions: <Widget>[
//         //             Padding(
//         //               padding: const EdgeInsets.only(top: 15.0, bottom: 30, right: 30, left: 30),
//         //               child: CustomFlatButton(
//         //                   onPressed: () => {
//         //                     Navigator.of(context).pop()
//         //                   },
//         //                   color: AppTheme.buttonColor,
//         //                   text: "Retry"),
//         //             )
//         //
//         //           ],
//         //         ),
//         //   );
//         // });
//         print("Response : ${response.body.toString()}");
//         return customers;
//       }
//     }
//   } on Exception catch (_, exce) {
//     throw Exception(exce);
//   } finally {
//     client.close();
//   }
// }

// void searchCustomer(String serviceType, BuildContext context) {
//   var formKey2 = GlobalKey<FormBuilderState>();
//   String searchTerm = "0";
//   bool showCustomer = false;
//   bool showEmptyCustomerList = false;
//   Customer? foundCustomer;
//   var searchOptions = [
//     "Customer number",
//     "Id number",
//   ];
//   TextEditingController searchCtrl =
//       TextEditingController(text: searchOptions[0]);
//   bool isLoading = false;
//   String selectedSearchType = searchOptions[0];
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (context) {
//       return StatefulBuilder(
//         builder: (context, setState) {
//           return WillPopScope(
//             onWillPop: () async => false,
//             child: AlertDialog(
//               title: Row(
//                 children: [
//                   const Expanded(
//                       child: Text(
//                     'Search Customer',
//                     textAlign: TextAlign.center,
//                   )),
//                   InkWell(
//                     onTap: () => Navigator.of(context).pop(),
//                     child: const Icon(
//                       Icons.cancel_outlined,
//                       color: Colors.black54,
//                       size: 28,
//                     ),
//                   )
//                 ],
//               ),
//               contentPadding:
//                   const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//               content: SizedBox(
//                   width: MediaQuery.of(context).size.width * .8,
//                   child: FormBuilder(
//                     key: formKey2,
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Row(
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.only(left: 8),
//                               child: Text(
//                                 "Search by ",
//                                 style: TextStyle(
//                                     color: Color.fromRGBO(20, 20, 43, 1)),
//                                 textAlign: TextAlign.start,
//                               ),
//                             ),
//                             Padding(
//                               padding: EdgeInsets.only(bottom: 1),
//                               child: Text(
//                                 "*",
//                                 style: TextStyle(color: Colors.red),
//                                 textAlign: TextAlign.start,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         CustomDropdown(
//                             hintText: 'Select search by',
//                             items: searchOptions,
//                             controller: searchCtrl,
//                             selectedStyle:
//                                 const TextStyle(fontWeight: FontWeight.normal),
//                             borderSide: const BorderSide(
//                                 color: Color.fromRGBO(0, 0, 235, 0.11),
//                                 width: 1.0),
//                             borderRadius: BorderRadius.circular(8.0),
//                             errorText: "Please select search by type",
//                             onChanged: (value) {
//                               print('Selected search: $value');
//                               setState(() {
//                                 showCustomer = false;
//                                 showEmptyCustomerList = false;
//                                 selectedSearchType = value;
//                               });
//                             }),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         const SizedBox(height: 4),
//                         FormBuilderTextField(
//                           cursorColor: Colors.black,
//                           name: 'number',
//                           keyboardType: selectedSearchType == "Customer name"
//                               ? TextInputType.text
//                               : TextInputType.number,
//                           decoration: buildInputDecoration(
//                             context,
//                             inputLabel: "",
//                             inputHint: '',
//                             backgroundColor:
//                                 const Color.fromRGBO(253, 253, 255, 1),
//                             borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                           ),
//                           validator: FormBuilderValidators.compose([
//                             FormBuilderValidators.required(
//                                 errorText: "Please provide a value"),
//                           ]),
//                         ),
//                       ],
//                     ),
//                   )),
//               actions: <Widget>[
//                 Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: CustomFlatButton(
//                           icon: isLoading
//                               ? const SizedBox(
//                                   width: 15,
//                                   height: 15,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                   ),
//                                 )
//                               : Container(),
//                           onPressed: () async {
//                             if (formKey2.currentState != null) {
//                               formKey2.currentState!.save();
//                               if (formKey2.currentState!.validate()) {
//                                 setState(() {
//                                   isLoading = true;
//                                 });
//
//                                 searchTerm =
//                                     formKey2.currentState!.value['number'];
//                                 FocusScope.of(context).unfocus();
//
//                                 try {
//                                   if (selectedSearchType == "Customer name") {
//                                     searchCustomerByName(searchTerm)
//                                         .then((value) {
//                                       print(value.length);
//                                       FocusScope.of(context).unfocus();
//                                       setState(() {
//                                         isLoading = false;
//                                       });
//                                       if (value.isEmpty) {
//                                         setState(() {
//                                           showCustomer = false;
//                                           showEmptyCustomerList = true;
//                                         });
//                                       } else {
//                                         Search searchParams = Search(
//                                             customers: value,
//                                             serviceType: serviceType);
//
//                                         Navigator.push(
//                                             context,
//                                             MaterialPageRoute(
//                                                 builder: (__) =>
//                                                     FilterCustomerScreen(
//                                                         searchParams)));
//                                       }
//                                     });
//                                   } else {
//                                     findCustomer(selectedSearchType, searchTerm,
//                                             serviceType)
//                                         .then((value) {
//                                       print(value.length);
//                                       FocusScope.of(context).unfocus();
//                                       setState(() {
//                                         isLoading = false;
//                                       });
//                                       if (value.isEmpty) {
//                                         setState(() {
//                                           showCustomer = false;
//                                           showEmptyCustomerList = true;
//                                         });
//                                       } else {
//                                         setState(() {
//                                           showCustomer = true;
//                                           showEmptyCustomerList = false;
//                                           foundCustomer = value[0];
//                                         });
//                                       }
//                                     });
//                                   }
//                                 } catch (exce) {
//                                   showDialog(
//                                     context: context,
//                                     barrierDismissible: false,
//                                     builder: (context) => WillPopScope(
//                                       onWillPop: () async => false,
//                                       child: AlertDialog(
//                                         title: const Text(
//                                           'Error',
//                                           textAlign: TextAlign.center,
//                                         ),
//                                         contentPadding:
//                                             const EdgeInsets.symmetric(
//                                                 horizontal: 45, vertical: 20),
//                                         content: SizedBox(
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .55,
//                                           child: Text(exce.toString()),
//                                         ),
//                                         actions: <Widget>[
//                                           Padding(
//                                             padding: const EdgeInsets.all(20.0),
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.end,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 150,
//                                                   child: CustomFlatButton(
//                                                       onPressed: () {
//                                                         Navigator.of(context)
//                                                             .pop();
//                                                       },
//                                                       color:
//                                                           AppTheme.buttonColor,
//                                                       text: "Retry"),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   );
//                                 }
//
//                                 // Navigator.of(context)
//                                 //     .pop(); // Close the bottom sheet dialog
//                               }
//                             }
//                           },
//                           color: AppTheme.buttonColor,
//                           text: "Search customer",
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 showCustomer
//                     ? Padding(
//                         padding: const EdgeInsets.all(10.0),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 if (serviceType == Constants.GET_LOAN_INFO) {
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (__) => LoanEnquiryScreen(
//                                               foundCustomer!)));
//                                 } else if (serviceType ==
//                                     Constants.DO_LOAN_REPAYMENT) {
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (__) => LoanRepaymentScreen(
//                                               foundCustomer!)));
//                                 } else if (serviceType ==
//                                     Constants.DO_CREATE_LOAN) {
//                                   LoanApplicationParams params =
//                                       LoanApplicationParams(
//                                           customerNumber:
//                                               foundCustomer!.customerNumber!,
//                                           maxLendingAmount:
//                                               foundCustomer!.lendingValue);
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (__) =>
//                                               LoanApplicationScreen(params,Constants.GET_LOAN_INFO)));
//                                 } else {
//                                   showSnackBar(context, "Customer details");
//                                 }
//                               },
//                               child: ListTile(
//                                 leading: const Icon(
//                                   Icons.account_circle_outlined,
//                                   size: 45,
//                                 ),
//                                 title: Text(foundCustomer!.name),
//                                 isThreeLine: true,
//                                 subtitle: Text(
//                                     "Id: ${foundCustomer!.nationalId} : ${foundCustomer!.customerNumber} \nPhone number: ${foundCustomer!.phoneNumber}"),
//                                 visualDensity: const VisualDensity(
//                                     horizontal: -4, vertical: -4),
//                                 dense: false,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                     vertical: 3, horizontal: 10),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   side: const BorderSide(
//                                     color: Color.fromRGBO(0, 0, 235, 0.11),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : Container(),
//                 showEmptyCustomerList
//                     ? Padding(
//                         padding: const EdgeInsets.all(10.0),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             ListTile(
//                               title: const Text(
//                                   "No customer found using the above search criteria"),
//                               visualDensity: const VisualDensity(
//                                   horizontal: -4, vertical: -4),
//                               dense: false,
//                               contentPadding: const EdgeInsets.symmetric(
//                                   vertical: 3, horizontal: 10),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                                 side: const BorderSide(
//                                   color: Color.fromRGBO(0, 0, 235, 0.11),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : Container()
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
// }
//
// void searchCustomerDetails(String serviceType, BuildContext context) {
//   var formKey2 = GlobalKey<FormBuilderState>();
//   String searchTerm = "0";
//   bool showCustomer = false;
//   bool showEmptyCustomerList = false;
//   Customer? foundCustomer;
//   var searchOptions = [
//     "Customer name",
//     "Customer number",
//     "Id number",
//     "Phone number"
//   ];
//   TextEditingController searchCtrl =
//       TextEditingController(text: searchOptions[0]);
//   bool isLoading = false;
//   String selectedSearchType = searchOptions[0];
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (context) {
//       return StatefulBuilder(
//         builder: (context, setState) {
//           return WillPopScope(
//             onWillPop: () async => false,
//             child: AlertDialog(
//               title: Row(
//                 children: [
//                   const Expanded(
//                       child: Text(
//                     'Search Customer2',
//                     textAlign: TextAlign.center,
//                   )),
//                   InkWell(
//                     onTap: () => Navigator.of(context).pop(),
//                     child: const Icon(
//                       Icons.cancel_outlined,
//                       color: Colors.black54,
//                       size: 28,
//                     ),
//                   )
//                 ],
//               ),
//               contentPadding:
//                   const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//               content: SizedBox(
//                   width: MediaQuery.of(context).size.width * .8,
//                   child: FormBuilder(
//                     key: formKey2,
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Row(
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.only(left: 8),
//                               child: Text(
//                                 "Search by ",
//                                 style: TextStyle(
//                                     color: Color.fromRGBO(20, 20, 43, 1)),
//                                 textAlign: TextAlign.start,
//                               ),
//                             ),
//                             Padding(
//                               padding: EdgeInsets.only(bottom: 1),
//                               child: Text(
//                                 "*",
//                                 style: TextStyle(color: Colors.red),
//                                 textAlign: TextAlign.start,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         CustomDropdown(
//                             hintText: 'Select search by',
//                             items: searchOptions,
//                             controller: searchCtrl,
//                             selectedStyle:
//                                 const TextStyle(fontWeight: FontWeight.normal),
//                             borderSide: const BorderSide(
//                                 color: Color.fromRGBO(0, 0, 235, 0.11),
//                                 width: 1.0),
//                             borderRadius: BorderRadius.circular(8.0),
//                             errorText: "Please select search by type",
//                             onChanged: (value) {
//                               print('Selected search: $value');
//                               setState(() {
//                                 showCustomer = false;
//                                 showEmptyCustomerList = false;
//                                 selectedSearchType = value;
//                               });
//                             }),
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         const SizedBox(height: 4),
//                         FormBuilderTextField(
//                           cursorColor: Colors.black,
//                           name: 'number',
//                           keyboardType: selectedSearchType == "Customer name"
//                               ? TextInputType.text
//                               : TextInputType.number,
//                           decoration: buildInputDecoration(
//                             context,
//                             inputLabel: "",
//                             inputHint: '',
//                             backgroundColor:
//                                 const Color.fromRGBO(253, 253, 255, 1),
//                             borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                           ),
//                           validator: FormBuilderValidators.compose([
//                             FormBuilderValidators.required(
//                                 errorText: "Please provide a value"),
//                           ]),
//                         ),
//                       ],
//                     ),
//                   )),
//               actions: <Widget>[
//                 Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(20.0),
//                         child: CustomFlatButton(
//                           icon: isLoading
//                               ? const SizedBox(
//                                   width: 15,
//                                   height: 15,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                   ),
//                                 )
//                               : Container(),
//                           onPressed: () async {
//                             if (formKey2.currentState != null) {
//                               formKey2.currentState!.save();
//                               if (formKey2.currentState!.validate()) {
//                                 setState(() {
//                                   isLoading = true;
//                                 });
//
//                                 searchTerm =
//                                     formKey2.currentState!.value['number'];
//                                 FocusScope.of(context).unfocus();
//
//                                 try {
//                                   if (selectedSearchType == "Customer name") {
//                                     searchCustomerByName(searchTerm)
//                                         .then((value) {
//                                       print(value.length);
//                                       FocusScope.of(context).unfocus();
//                                       setState(() {
//                                         isLoading = false;
//                                       });
//                                       if (value.isEmpty) {
//                                         setState(() {
//                                           showCustomer = false;
//                                           showEmptyCustomerList = true;
//                                         });
//                                       } else {
//                                         Search searchParams = Search(
//                                             customers: value,
//                                             serviceType: serviceType);
//
//                                         Navigator.push(
//                                             context,
//                                             MaterialPageRoute(
//                                                 builder: (__) =>
//                                                     CustomerDetailsScreen(
//                                                         searchParams)));
//                                       }
//                                     });
//                                   } else {
//                                     //Amended this to include only the customer details
//                                     findCustomer(selectedSearchType, searchTerm,
//                                             serviceType)
//                                         .then((value) {
//                                       FocusScope.of(context).unfocus();
//                                       // setState(() {
//                                       //   isLoading = false;
//                                       // });
//                                       print(
//                                           "******************************************************");
//                                       print(
//                                           'selected search type $selectedSearchType');
//                                       print('search term $searchTerm');
//                                       print('service type $serviceType');
//                                       if (value.isEmpty) {
//                                         setState(() {
//                                           showCustomer = false;
//                                           showEmptyCustomerList = true;
//                                         });
//                                       } else {
//                                         print(
//                                             "******************************************************");
//                                         print(value[0].name);
//                                         /*searchCustomerByName(value[0].name)
//                                             .then((customerDetails) {*/
//
//                                         // print(customerDetails.first.name);
//                                         FocusScope.of(context).unfocus();
//                                         setState(() {
//                                           isLoading = false;
//                                         });
//                                         if (value.isEmpty) {
//                                           setState(() {
//                                             showCustomer = false;
//                                             showEmptyCustomerList = true;
//                                           });
//                                         } else {
//                                           Search searchParams = Search(
//                                               customers: value,
//                                               serviceType: serviceType);
//
//                                           Navigator.push(
//                                               context,
//                                               MaterialPageRoute(
//                                                   builder: (__) =>
//                                                       CustomerDetailsScreen(
//                                                           searchParams)));
//                                         }
//                                         //});
//
//                                         // setState(() {
//                                         //   showCustomer = true;
//                                         //   showEmptyCustomerList = false;
//                                         //   foundCustomer = value[0];
//                                         // });
//                                       }
//                                     });
//                                   }
//                                 } catch (exce) {
//                                   showDialog(
//                                     context: context,
//                                     barrierDismissible: false,
//                                     builder: (context) => WillPopScope(
//                                       onWillPop: () async => false,
//                                       child: AlertDialog(
//                                         title: const Text(
//                                           'Error',
//                                           textAlign: TextAlign.center,
//                                         ),
//                                         contentPadding:
//                                             const EdgeInsets.symmetric(
//                                                 horizontal: 45, vertical: 20),
//                                         content: SizedBox(
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .55,
//                                           child: Text(exce.toString()),
//                                         ),
//                                         actions: <Widget>[
//                                           Padding(
//                                             padding: const EdgeInsets.all(20.0),
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.end,
//                                               children: [
//                                                 SizedBox(
//                                                   width: 150,
//                                                   child: CustomFlatButton(
//                                                       onPressed: () {
//                                                         Navigator.of(context)
//                                                             .pop();
//                                                       },
//                                                       color:
//                                                           AppTheme.buttonColor,
//                                                       text: "Retry"),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   );
//                                 }
//
//                                 // Navigator.of(context)
//                                 //     .pop(); // Close the bottom sheet dialog
//                               }
//                             }
//                           },
//                           color: AppTheme.buttonColor,
//                           text: "Search customer",
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 showCustomer
//                     ? Padding(
//                         padding: const EdgeInsets.all(10.0),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 if (serviceType == Constants.GET_LOAN_INFO) {
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (__) => LoanEnquiryScreen(
//                                               foundCustomer!)));
//                                 } else if (serviceType ==
//                                     Constants.DO_LOAN_REPAYMENT) {
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (__) => LoanRepaymentScreen(
//                                               foundCustomer!)));
//                                 } else if (serviceType ==
//                                     Constants.DO_CREATE_LOAN) {
//                                   LoanApplicationParams params =
//                                       LoanApplicationParams(
//                                           customerNumber: searchTerm,
//                                           maxLendingAmount:
//                                               foundCustomer!.lendingValue);
//                                   Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                           builder: (__) =>
//                                               LoanApplicationScreen(params,Constants.GET_LOAN_INFO)));
//                                 } else {
//                                   showSnackBar(context, "Customer details");
//                                 }
//                               },
//                               child: ListTile(
//                                 leading: const Icon(
//                                   Icons.account_circle_outlined,
//                                   size: 45,
//                                 ),
//                                 title: Text(foundCustomer!.name),
//                                 isThreeLine: true,
//                                 subtitle: Text(
//                                     "Id number: ${foundCustomer!.nationalId} \nPhone number: ${foundCustomer!.phoneNumber}"),
//                                 visualDensity: const VisualDensity(
//                                     horizontal: -4, vertical: -4),
//                                 dense: false,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                     vertical: 3, horizontal: 10),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   side: const BorderSide(
//                                     color: Color.fromRGBO(0, 0, 235, 0.11),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : Container(),
//                 showEmptyCustomerList
//                     ? Padding(
//                         padding: const EdgeInsets.all(10.0),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             ListTile(
//                               title: const Text(
//                                   "No customer found using the above search criteria"),
//                               visualDensity: const VisualDensity(
//                                   horizontal: -4, vertical: -4),
//                               dense: false,
//                               contentPadding: const EdgeInsets.symmetric(
//                                   vertical: 3, horizontal: 10),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                                 side: const BorderSide(
//                                   color: Color.fromRGBO(0, 0, 235, 0.11),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       )
//                     : Container()
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
// }

void fetchReport(BuildContext context) {
  var formKey2 = GlobalKey<FormBuilderState>();
  String reportDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  bool showCustomer = false;
  bool showEmptyCustomerList = false;
  Customer? foundCustomer;
  var searchOptions = ["Customer name", "Customer number", "Id number"];
  TextEditingController searchCtrl =
      TextEditingController(text: searchOptions[0]);
  bool isLoading = false;
  String selectedSearchType = searchOptions[0];
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              title: Row(
                children: [
                  const Expanded(
                      child: Text(
                    'Report for? ',
                    textAlign: TextAlign.center,
                  )),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(
                      Icons.cancel_outlined,
                      color: Colors.black54,
                      size: 28,
                    ),
                  )
                ],
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              content: SizedBox(
                  width: MediaQuery.of(context).size.width * .8,
                  child: FormBuilder(
                    key: formKey2,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                "Select date ",
                                style: TextStyle(
                                    color: Color.fromRGBO(20, 20, 43, 1)),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: 1),
                              child: Text(
                                "*",
                                style: TextStyle(color: Colors.red),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        kIsWeb
                            ? Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () async {
                                        var datePicked = await DatePicker
                                            .showSimpleDatePicker(context,
                                                // initialDate: DateTime(2020),
                                                firstDate: DateTime(1930),
                                                lastDate: DateTime.now(),
                                                dateFormat: "d/MM/yyyy",
                                                locale:
                                                    DateTimePickerLocale.en_us,
                                                looping: true,
                                                textColor: Colors.black);

                                        setState(() {
                                          reportDate = DateFormat('dd/MM/yyyy')
                                              .format(datePicked!);
                                          print(reportDate);
                                        });
                                      },
                                      splashColor: Colors.white,
                                      highlightColor: Colors.white,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 15, horizontal: 20),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: const Color.fromRGBO(
                                                0, 0, 235, 0.11),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                        child: Text(
                                          reportDate,
                                          style: const TextStyle(
                                              overflow: TextOverflow.ellipsis,
                                              color: Colors.black),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : TimePickerSpinnerPopUp(
                                mode: CupertinoDatePickerMode.date,
                                initTime: DateTime.now(),
                                minTime: DateTime.now()
                                    .subtract(const Duration(days: 1000000)),
                                maxTime: DateTime.now()
                                    .add(const Duration(days: 1000000)),
                                minuteInterval: 1,
                                padding:
                                    const EdgeInsets.fromLTRB(12, 10, 12, 10),
                                cancelText: 'Cancel',
                                confirmText: 'OK',
                                pressType: PressType.singlePress,
                                timeFormat: 'dd/MM/yyyy',
                                // Customize your time widget
                                timeWidgetBuilder: (dateTime) {
                                  return Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 15, horizontal: 20),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: const Color.fromRGBO(
                                                  0, 0, 235, 0.11),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          child: Text(
                                            reportDate,
                                            style: const TextStyle(
                                                overflow: TextOverflow.ellipsis,
                                                color: Colors.black),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                                onChange: (dateTime) {
                                  // Implement your logic with select dateTime
                                  setState(() {
                                    reportDate = DateFormat('dd/MM/yyyy')
                                        .format(dateTime);
                                  });
                                },
                              ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  )),
              actions: <Widget>[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: CustomFlatButton(
                          icon: isLoading
                              ? const SizedBox(
                                  width: 15,
                                  height: 15,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : Container(),
                          onPressed: () async {
                            if (formKey2.currentState != null) {
                              formKey2.currentState!.save();
                              if (formKey2.currentState!.validate()) {
                                setState(() {
                                  isLoading = true;
                                });

                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (__) =>
                                            DisbursementReportScreen(
                                                reportDate))).then((value) {
                                  setState(() {
                                    isLoading = false;
                                  });
                                });
                                // Navigator.of(context)
                                //     .pop(); // Close the bottom sheet dialog
                              }
                            }
                          },
                          color: AppTheme.buttonColor,
                          text: "Fetch Report",
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

Future<List<CustomerWF>> fetchApprovalList() async {
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: Constants.FETCH_CUSTOMER_WF_LIST,
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
            }))
        .timeout(const Duration(seconds: 35), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    List<CustomerWF> approvalList = [];
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.statusCode.toString()}");
      throw Exception("An error occurred while fetching approval list.");
    } else {
      var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;
      print("Response code : $responseCode");
      // print("Response : ${decodedResponse[Constants.CUSTOMER_WF]["COLLATERAL"]}");

      if (responseCode == Constants.XAPI_APPROVED) {
        var parsedList = decodedResponse[Constants.CUSTOMER_WF];
        print("Customers $parsedList");

        for (var item in parsedList) {
          CustomerWF currentItem = CustomerWF.fromJson(item);
          approvalList.add(currentItem);
        }
        return approvalList;
      } else {
        return approvalList;
      }
    }
  } on Exception catch (_, exce) {
    throw Exception(exce);
  } finally {
    client.close();
  }
}

Future<AppCustomer?> fetchApprovalListItem(String wfID) async {
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: Constants.FETCH_CUSTOMER_WF_ITEM,
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
              "WORKFLOW_ID": int.parse(wfID),
            }))
        .timeout(const Duration(seconds: 165), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
      throw Exception("An error occurred while fetching approval list item. ");
    } else {
      var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;
      var customer = decodedResponse['CUSTOMER_WF'];
      // print("Response code : $responseCode");
      print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
      // print("Response cust: ${AppCustomer.fromJson(customer[0]).collateral}");
      if (responseCode == Constants.XAPI_APPROVED) {
        AppCustomer currentCustomer = AppCustomer.fromJson(customer[0]);
        print("Current cust ${currentCustomer.lastName}");
        return currentCustomer;
      } else {
        return null;
      }
    }
  } on Exception catch (_, exce) {
    print(exce.toString());
    throw Exception(exce);
  } finally {
    client.close();
  }
}

Future<CustomerWFImages?> fetchApprovalListItemImages(String wfID) async {
  String? deviceId;
  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  var client = http.Client();

  try {
    final requestBody = {
      Constants.OPERATION: Constants.FETCH_CUSTOMER_WF_IMAGES,
      "WORKFLOW_ID": int.parse(wfID),
      Constants.DEVICE_ID: encryptedId,
      Constants.TRAN_ID: tranId,
    };
    print(
        "[FCI] Sending request to backend: OPERATION=${Constants.FETCH_CUSTOMER_WF_IMAGES}, WORKFLOW_ID=$wfID, TRAN_ID=$tranId, url=${Constants.url}");

    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode(requestBody))
        .timeout(const Duration(seconds: 165), onTimeout: () {
      throw Exception("Please check your internet connection");
    });

    print("[FCI] Received response: statusCode=${response.statusCode}");

    if (response.statusCode != 200) {
      print("[FCI] Error response body: ${response.body}");
      throw Exception(
          "An error occurred while fetching approval list item images.");
    }

    var decodedResponse =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    var responseCode = decodedResponse['RESPONSE_CODE'] as String?;
    var responseMsg = decodedResponse['RESPONSE_MSG'] as String?;
    print(
        "[FCI] Response: RESPONSE_CODE=$responseCode, RESPONSE_MSG=$responseMsg");

    if (responseCode == Constants.XAPI_APPROVED) {
      // FCI response: images are in CUSTOMER_WF[0] (same key as FCW)
      var customerWf = decodedResponse[Constants.CUSTOMER_WF];
      if (customerWf is List && customerWf.isNotEmpty) {
        var imagesJson = customerWf[0] as Map<String, dynamic>;
        var images = CustomerWFImages.fromJson(imagesJson);
        print(
            "[FCI] Success: parsed images (idFront=${images.idImageFront.isNotEmpty}, idBack=${images.idImageBack.isNotEmpty}, photo=${images.photo.isNotEmpty}, signature=${images.signature.isNotEmpty})");
        return images;
      }
      print("[FCI] Success but CUSTOMER_WF empty or missing");
    } else {
      print("[FCI] Backend returned non-success: RESPONSE_CODE=$responseCode");
    }
    return null;
  } on Exception catch (_, exce) {
    print("[FCI] Exception: $exce");
    rethrow;
  } finally {
    client.close();
  }
}

Future<List<Transaction>> fetchLoanHistory(String loanAccountNumber) async {
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: "FAH",
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
              "LOAN_ACCOUNT_NO": loanAccountNumber
            }))
        .timeout(const Duration(seconds: 55), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
      throw Exception("An error occurred while fetching loan history. ");
    } else {
      var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;

      List<Transaction> transactions = [];

      print("Respons : $decodedResponse");
      //print("Response cust: ${AppCustomer.fromJson(customer[0]).firstName}");
      if (responseCode == Constants.XAPI_APPROVED) {
        var histories = decodedResponse['ACCOUNT_HISTORY'];

        for (var history in histories) {
          Transaction transaction = Transaction.fromJson(history);
          transactions.add(transaction);
        }
        return transactions;
      } else {
        return transactions;
      }
    }
  } on Exception catch (_, exce) {
    print(exce.toString());
    throw Exception(exce);
  } finally {
    client.close();
  }
}

Future<List<DisbursementItem>> fetchDisbursementReport(String date) async {
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: "FDS",
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
              "SEARCH_DATE": date
            }))
        .timeout(const Duration(seconds: 55), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
      throw Exception("An error occurred while fetching loan history. ");
    } else {
      var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;

      List<DisbursementItem> disbursedItems = [];

      // print("Response : $decodedResponse");
      //print("Response cust: ${Customer.fromJson(customer[0]).firstName}");
      if (responseCode == Constants.XAPI_APPROVED) {
        print("passed");
        var disbursementItemsList = decodedResponse['DISB_ITEMS'];

        for (var item in disbursementItemsList) {
          DisbursementItem currentItem = DisbursementItem.fromJson(item);
          disbursedItems.add(currentItem);
        }
      }
      print("Disbursement length ${disbursedItems.length}");
      return disbursedItems;
    }
  } on Exception catch (_, exce) {
    print(exce.toString());
    throw Exception(exce);
  } finally {
    client.close();
  }
}

// Future<List<Customer>> searchCustomerByName(String searchTerm) async {
//   String? deviceId;
//
//   String tranId = DateTime.now().millisecondsSinceEpoch.toString();
//   if (kIsWeb) {
//     deviceId = "UE1A.230829.030";
//   } else {
//     deviceId = getDeviceIdSync();
//   }
//   String? encryptedId = EICrypt.encrypt(deviceId!);
//
//   print("Encrypted id : $encryptedId");
//   var client = http.Client();
//
//   try {
//     var response = await client
//         .post(Uri.parse(Constants.url),
//             headers: {"Content-Type": "application/json"},
//             body: jsonEncode({
//               Constants.OPERATION: Constants.SEARCH_CUSTOMER_BY_NAME,
//               Constants.TRAN_ID: tranId,
//               Constants.DEVICE_ID: encryptedId,
//               Constants.SEARCH_BY: EICrypt.encrypt(Constants.CUSTOMER_NAME),
//               Constants.SEARCH_BY_VALUE: EICrypt.encrypt(searchTerm.trim()),
//             }))
//         .timeout(const Duration(seconds: 135), onTimeout: () {
//       print("timeout");
//       throw Exception("Please check your internet connection");
//     });
//
//     print(response.statusCode);
//     if (response.statusCode != 200) {
//       print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
//       throw Exception("An error occurred while fetching loan history. ");
//     } else {
//       var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//       var responseCode = decodedResponse['RESPONSE_CODE'] as String;
//       var customer = decodedResponse['CUSTOMERS'];
//       print("Response : $decodedResponse");
//       //print("Response cust: ${Customer.fromJson(customer[0]).firstName}");
//       if (responseCode == Constants.XAPI_APPROVED) {
//         print("passed");
//         var fetchedData = decodedResponse[Constants.CUSTOMERS];
//         var parsed = null;
//         if (fetchedData is String) {
//           parsed = jsonDecode(fetchedData).cast<Map<String, dynamic>>();
//         } else {
//           parsed = fetchedData..cast<Map<String, dynamic>>();
//         }
//         var first = parsed[0];
//
//         List<Customer> customers = [];
//
//         for (var user in parsed) {
//           // var accounts = jsonDecode(user[Constants.ACCOUNTS]);
//           // var loanAccounts = jsonDecode(user[Constants.LOAN_ACCOUNTS]);
//           var nextOfKins = user["NEXT_OF_KIN"];
//
//           List<Account> customerAccounts = [];
//           List<LoanAccount> customerLoanAccounts = [];
//           List<LoanProduct> availableLoanProducts = [];
//           List<NextOfKin> customerNextOfKins = [];
//
//           for (var nextOfKin in nextOfKins) {
//             NextOfKin kin = NextOfKin.fromJson(nextOfKin);
//             print("kin added ${kin.firstName}");
//             customerNextOfKins.add(kin);
//           }
//           //
//           // for (var loanAccount in loanAccounts) {
//           //   LoanAccount currentLoanAccount = LoanAccount(
//           //     name: loanAccount[Constants.PRODUCT_NAME],
//           //     accountNumber: loanAccount[Constants.ACCOUNT],
//           //     payOffBalance: loanAccount[Constants.PAY_OFF_BALANCE].toString(),
//           //     startDate: loanAccount['START_DATE'],
//           //     maturityDate: loanAccount['MATURITY_DATE']
//           //   );
//           //   customerLoanAccounts.add(currentLoanAccount);
//           // }
//           //
//           // for (var loanProduct in loanProducts) {
//           //   LoanProduct currentLoanProduct = LoanProduct(
//           //       productCode: loanProduct[Constants.LOAN_PRODUCT_CODE],
//           //       termCode: loanProduct["TERM_CODE"],
//           //       termValue: int.parse(loanProduct["TERM_VALUE"]),
//           //       productDescription: loanProduct[Constants.LOAN_PRODUCT_DESC]);
//           //   availableLoanProducts.add(currentLoanProduct);
//           // }
//
//           String name = user[Constants.CUSTOMER_NAME];
//           String phone = user[Constants.CUSTOMER_PHONE];
//           String nationalId = user[Constants.CUSTOMER_NATIONAL_ID];
//           String customerNo = user[Constants.CUSTOMER_NO];
//           print("User ${user}");
//
//           var address = user["ADDRESS"];
//
//           String lendingValue = "1000";
//
//           print("$name, $phone, $nationalId, $customerNo");
//
//           List<Map<String, dynamic>> loanProductJsonList = availableLoanProducts
//               .map((loanProduct) => loanProduct.toJson())
//               .toList();
//
//           // String loanProductsJson = json.encode(loanProductJsonList);
//           // final prefs = await SharedPreferences.getInstance();
//           // await prefs.setString('loanProducts', loanProductsJson);
//
//           // Customer foundCustomer = Customer(
//           //     homeAddress: address["CUSTOM_LOCATION_1"],
//           //     businessAddress: address["CUSTOM_LOCATION_2"],
//           //     businessDescription: address["CUSTOM_LOCATION_3"],
//           //     name: name,
//           //     id: customerNo,
//           //     customerNumber: customerNo,
//           //     phoneNumber: phone,
//           //     nationalId: nationalId,
//           //     depositAccounts: customerAccounts,
//           //     loanAccounts: customerLoanAccounts,
//           //     loanProducts: availableLoanProducts,
//           //     lendingValue: lendingValue,
//           //     nextOfKins: customerNextOfKins,
//           //     microLoanProduct: MicroLoanProduct.fromJson(
//           //         jsonDecode(user["MICRO_LOAN_PRODUCT"])
//           //             as Map<String, dynamic>));
//
//           customers.add(foundCustomer);
//           print(customers.length);
//         }
//         return customers;
//       } else {
//         return [];
//       }
//     }
//   } on Exception catch (_, exce) {
//     print(exce.toString());
//     throw Exception(exce);
//   } finally {
//     client.close();
//   }
// }

Future<String> fetchUser() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  var userName = prefs.getString('agent_name') ?? '';

  return userName;
}

Future<List<LoanWF>> fetchLoanApprovalList() async {
  var userName = "";
  fetchUser().then((value) {
    userName = value;
  });
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: Constants.FETCH_LOAN_WF_LIST,
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
              Constants.USERNAME: userName
            }))
        .timeout(const Duration(seconds: 35), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    List<LoanWF> approvalList = [];
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.statusCode.toString()}");
      throw Exception("An error occurred while fetching loan approval list.");
    } else {
      var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;
      print("Response code : $responseCode");
      print("Response : ${response.body.toString()}");

      if (responseCode == Constants.XAPI_APPROVED) {
        var parsedList = decodedResponse["LOAN_WF"];

        for (var item in parsedList) {
          LoanWF currentItem = LoanWF.fromJson(item);
          approvalList.add(currentItem);
        }
        return approvalList;
      } else {
        return approvalList;
      }
    }
  } on Exception catch (_, exce) {
    throw Exception(exce);
  } finally {
    client.close();
  }
}

Future<LoanWF?> fetchLoanApprovalListItem(String wfID) async {
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);

  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: Constants.FETCH_LOAN_WF_ITEM,
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
              "WORKFLOW_ID": int.parse(wfID),
            }))
        .timeout(const Duration(seconds: 35), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
      throw Exception(
          "An error occurred while fetching loan approval list item. ");
    } else {
      var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;
      var loan = decodedResponse['LOAN_WF'];
      print("Response code : $responseCode");
      print("Response cust: ");
      if (responseCode == Constants.XAPI_APPROVED) {
        LoanWF currentLoan = LoanWF.fromJson(loan[0]);
        return currentLoan;
      } else {
        return null;
      }
    }
  } on Exception catch (_, exce) {
    throw Exception(exce);
  } finally {
    client.close();
  }
}

Future<String> fileToBase64String(Uint8List bytes) async {
  // List<int> bytes = kIsWeb ? _readFileByte(file.path) as List<int>: await file.readAsBytes();
  if (bytes.isNotEmpty) {
    String base64String = base64Encode(bytes);

    return base64String;
  } else {
    throw Exception('File not found');
  }
}

Future<List<int>?> _readFileByte(String filePath) async {
  Uri myUri = Uri.parse(filePath);
  File audioFile = new File.fromUri(myUri);
  List<int> bytes = [];
  await audioFile.readAsBytes().then((value) {
    bytes = value.toList();
    print('reading of bytes is completed');
  }).catchError((onError) {
    print(
        'Exception Error while reading audio from path:' + onError.toString());
  });
  return bytes;
}

bool isfoldercreated = false;
Directory? directory;

checkdocumentfolder() async {
  try {
    if (!isfoldercreated) {
      directory = await getApplicationDocumentsDirectory();
      await directory!.exists().then((value) {
        if (value) directory!.create();
        isfoldercreated = true;
      });
    }
  } catch (e) {
    print(e);
  }
}

Future<File> fileFromBase64String2(String base64String, String fileName) async {
  Uint8List decodedbytes = base64.decode(base64String);
  File decodedimgfile = await File(fileName).writeAsBytes(decodedbytes);
  String decodedpath = decodedimgfile.path;
  return decodedimgfile;
}

Future<File> fileFromBase64String(String base64String, String fileName) async {
  try {
    var bytes = base64.decode(base64String);
    String dir = (await getExternalStorageDirectory())?.path ?? "";
    final currentTime = DateTime.now();
    final formattedTime =
        '${currentTime.year}-${currentTime.month}-${currentTime.day}-${currentTime.hour}-${currentTime.minute}-${currentTime.second}';

    File file = File(
        '$dir/$formattedTime/$fileName.png'); // Specify the desired file name

    if (!file.existsSync()) {
      await file.create(recursive: true);
    }

    await file.writeAsBytes(bytes);

    print("Path ${file.path}");
    return file;
  } catch (e) {
    throw Exception('Failed to create file from base64 string: $e');
  }
}

Future<File?> pdfFromBase64String(String base64String) async {
  try {
    final List<int> data = base64Decode(base64String);

    if (data.isEmpty) {
      print('Error: Empty base64 data.');
      return null;
    }

    final directory = await getExternalStorageDirectory();
    final currentTime = DateTime.now();
    final formattedTime =
        '${currentTime.year}-${currentTime.month}-${currentTime.day}-${currentTime.hour}-${currentTime.minute}-${currentTime.second}';
    final fileName = 'user_doc_$formattedTime.pdf';
    final file = File('${directory?.path}/$fileName');

    if (!file.existsSync()) {
      await file.create();
    }

    await file.writeAsBytes(data);

    if (await file.length() <= 0) {
      print('Error: Empty PDF file.');
      return null;
    }

    return file;
  } catch (e) {
    print('Error: $e');
    return null;
  }
}

Future<CustomerChoice?> getCustomerCreateInputChoices() async {
  String? deviceId;

  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);
  print("Encrypted id : $encryptedId");
  var client = http.Client();

  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: Constants.GET_CUSTOMER_CREATE_INPUTS,
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
            }))
        .timeout(const Duration(seconds: 85), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    // List<dynamic> customers = List.empty();
    CustomerChoice? customerChoice;
    if (response.statusCode != 200) {
      print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");
      throw Exception("An error occurred while fetching input choices.");
    } else {
      var decodedResponse =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      var responseCode = decodedResponse['RESPONSE_CODE'] as String;
      print("Response code : $decodedResponse");
      if (responseCode == Constants.XAPI_APPROVED) {
        //var fetchedData = decodedResponse[Constants.CUSTOMERS]  ;
        customerChoice = CustomerChoice.fromJson(decodedResponse);
      } else {
        print("Response : ${response.body.toString()}");
      }
      return customerChoice;
    }
  } on Exception catch (_, exce) {
    throw Exception(exce);
  } finally {
    client.close();
  }
}

Future<List<String>> getLoanOfficers() async {
  var userName = await fetchUser();
  print("Username $userName");
  String? deviceId;
  String tranId = DateTime.now().millisecondsSinceEpoch.toString();
  if (kIsWeb) {
    deviceId = "UE1A.230829.030";
  } else {
    deviceId = getDeviceIdSync();
  }
  String? encryptedId = EICrypt.encrypt(deviceId!);
  print("Encrypted id : $encryptedId");
  var client = http.Client();
  try {
    var response = await client
        .post(Uri.parse(Constants.url),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              Constants.OPERATION: "FLO",
              Constants.TRAN_ID: tranId,
              Constants.DEVICE_ID: encryptedId,
              Constants.USERNAME: userName
            }))
        .timeout(const Duration(seconds: 85), onTimeout: () {
      print("timeout");
      throw Exception("Please check your internet connection");
    });

    print(response.statusCode);
    print("\n\n\n\n\n\n\nResponse :${response.body.toString()}");

    if (response.statusCode != 200) {
      throw Exception("An error occurred while fetching input choices.");
    }

    var decodedResponse =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    var responseCode = decodedResponse['RESPONSE_CODE'] as String;
    print("Response code : $decodedResponse");

    if (responseCode == Constants.XAPI_APPROVED) {
      var officersRaw = decodedResponse["LOAN_OFFICERS"];
      if (officersRaw == null || officersRaw is! List) {
        return [];
      }
      List<String> loanOfficers = [];
      for (var officer in officersRaw) {
        if (officer is Map<String, dynamic>) {
          LoanOfficer currentOfficer = LoanOfficer.fromJson(officer);
          loanOfficers.add("${currentOfficer.loginId}~${currentOfficer.name}");
        }
      }
      print("Loan officers count: ${loanOfficers.length}");
      return loanOfficers;
    }
    return [];
  } on Exception catch (_, exce) {
    throw Exception(exce);
  } finally {
    client.close();
  }
}

String splitString(String inputString) {
  List<String> parts = inputString.split('~');
  return parts[1];
}

void showSnackBar(BuildContext context, String message) {
  final snackBar = SnackBar(
    content: Text(message),
    duration: const Duration(seconds: 3), // Adjust the duration as needed
    action: SnackBarAction(
      label: 'Close',
      onPressed: () {
        // Perform some action when the user presses the "Close" button.
      },
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

void downloadBase64AsPDF(String base64String, String fileName) {
  List<int> bytes = base64Decode(base64String);

  final blob = html.Blob([Uint8List.fromList(bytes)]);

  final url = html.Url.createObjectUrlFromBlob(blob);

  final anchor = html.AnchorElement(href: url)
    ..setAttribute('download', "$fileName.pdf")
    ..click();

  html.Url.revokeObjectUrl(url);
}

String generateRandomString() {
  Random random = Random();

  String generatePart(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return List.generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  String part1 = generatePart(4).toUpperCase();
  String part2 = generatePart(6).toUpperCase();
  String part3 = generatePart(3).toUpperCase();

  return '$part1.$part2.$part3';
}

// Future<void> initializeDeviceId() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   fetchDeviceId().then((value) async {
//     String? deviceId = value;
//
//     if (deviceId == null || deviceId.isEmpty) {
//       // Generate a random string in the format XXXX.XXXXXX.XXX
//       print("Here");
//       String randomString = generateRandomString();
//       print("Device Id : $randomString");
//
//       // Save the generated random string as deviceId
//       await prefs.setString('deviceId', randomString).then((value) {
//         if (value) {
//           print("Saved Id ${fetchDeviceId()}");
//         }
//       });
//     }
//   });
// }

Future<String> fetchDeviceId() async {
  await DeviceIdManager.fetchDeviceId();
  print("Manager Id : ${DeviceIdManager.deviceId}");
  return DeviceIdManager.deviceId;
}

String getDeviceIdSync() {
  //Wangige Loan Officer
//String deviceId="4YDC.SWWBCY.SRX";
  //Unit menager device ID;
  // String  deviceId="2RPP.JIM1I7.RUS";

  //Collections officer;
  // String deviceId="FSMM.ET44W5.VJK";
  // return deviceId;
//For Production
//   print("Device ID Sync ${DeviceIdManager.deviceId}");
//    return DeviceIdManager.deviceId; // Return for Production
  return "FSPK.SKK4BL.C5A";
  // return 'MC3I.WTUW99.XBD'; // remove after test
  // return 'PSD7.ELBG78.59N'; // remove after test
}

void checkTimeInRange() {
  // Define the time range
  TimeOfDay startTime = TimeOfDay(hour: 7, minute: 30);
  TimeOfDay endTime = TimeOfDay(hour: 18, minute: 30);

  // Get the current time
  DateTime now = DateTime.now();
  TimeOfDay currentTime = TimeOfDay(hour: now.hour, minute: now.minute);

  // Check if the current time is between the start and end times
  if (currentTime.hour >= startTime.hour && currentTime.hour <= endTime.hour) {
    if (currentTime.hour == startTime.hour &&
        currentTime.minute < startTime.minute) {
      print('Current time is before the start time');
    } else if (currentTime.hour == endTime.hour &&
        currentTime.minute > endTime.minute) {
      print('Current time is after the end time');
    } else {
      print('Current time is between the start and end times');
    }
  } else {
    print('Current time is not between the start and end times');
  }
}
