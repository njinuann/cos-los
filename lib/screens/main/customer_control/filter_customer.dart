//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
//
// import '../../../core/models/search_customer.dart';
// import '../../../core/themes/app_theme.dart';
// import '../../../helpers/build_input_decoration.dart';
//
// class FilterCustomerScreen extends StatefulWidget {
//   Search searchParams;
//   FilterCustomerScreen(this.searchParams,{super.key});
//
//   @override
//   State<FilterCustomerScreen> createState() => _FilterCustomerScreenState();
// }
//
// class _FilterCustomerScreenState extends State<FilterCustomerScreen> {
//
//   String filter = '';
//
//   bool loading = false;
//
//   @override
//   void initState() {
//     super.initState();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//           backgroundColor: Colors.white,
//           elevation: 0,
//           title: Text(
//             "Search customer by name",
//             style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                 fontWeight: FontWeight.w500,
//                 color: const Color.fromRGBO(0, 82, 180, 1),
//                 fontSize: 18),
//             textAlign: TextAlign.start,
//           ),
//           leading: IconButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               icon: const Icon(Icons.arrow_back_sharp,
//                   color: AppTheme.buttonColor)),
//           systemOverlayStyle: const SystemUiOverlayStyle(
//             statusBarColor: Colors.white,
//             statusBarIconBrightness: Brightness.dark,
//           )),
//       body:GestureDetector(
//         child: Padding(
//           padding: kIsWeb
//               ? EdgeInsets.symmetric(
//               horizontal: MediaQuery.of(context).size.width * 0.13)
//               : const EdgeInsets.all(10.0),
//           child: Column(
//             children: [
//
//               Padding(
//                 padding: const EdgeInsets.all(10.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Row(
//                       children: [
//                         Padding(
//                           padding: EdgeInsets.only(left: 8),
//                           child: Text(
//                             "Customer name ",
//                             textAlign: TextAlign.start,
//                           ),
//                         ),
//                         Padding(
//                           padding: EdgeInsets.only(bottom: 3),
//                           child: Text(
//                             "",
//                             style: TextStyle(color: Colors.red),
//                             textAlign: TextAlign.start,
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     const SizedBox(height: 4),
//                     TextField(
//                       autofocus: true,
//                       decoration: buildInputDecoration(context,
//                           inputLabel: "",
//                           inputHint: '',
//                           inputHintColor: Colors.grey,
//                           backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                           borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                           ),
//
//                       onChanged: (value) {
//                         setState(() {
//                           filter = value;
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Expanded(
//               //   child: ListView.builder(
//               //     shrinkWrap: true,
//               //     scrollDirection: Axis.vertical,
//               //     itemCount: filteredItems.length,
//               //     itemBuilder: (BuildContext context, int index) => Padding(
//               //       padding: const EdgeInsets.all(10.0),
//               //       child: Column(
//               //         mainAxisSize: MainAxisSize.min,
//               //         children: [
//               //           InkWell(
//               //             onTap: () {
//               //               showDialog(
//               //                 context: context,
//               //                 builder: (BuildContext context) {
//               //                   return const AlertDialog(
//               //                     backgroundColor: Colors.transparent,
//               //                     content: Column(
//               //                       mainAxisSize: MainAxisSize.min,
//               //                       children: [
//               //                         CircularProgressIndicator(
//               //                           color: AppTheme.primaryColor,
//               //                           strokeWidth: 2.0,
//               //                         ) // Text to indicate loading
//               //                       ],
//               //                     ),
//               //                   );
//               //                 },
//               //               );
//               //               String serviceType = widget.searchParams.serviceType;
//               //               print("Id number , ${filteredItems[index].nationalId}");
//               //               findCustomer("Id number", filteredItems[index].nationalId, serviceType).then((value) {
//               //                 print(value.length);
//               //                 FocusScope.of(context).unfocus();
//               //                 // setState(() {
//               //                 //   isLoading = false;
//               //                 // });
//               //                 if (value.isEmpty) {
//               //                   //Show error
//               //                 } else {
//               //                   Customer foundCustomer = value[0];
//               //                   Navigator.pop(context);
//               //                   if (serviceType == Constants.GET_LOAN_INFO) {
//               //
//               //
//               //                     Navigator.push(
//               //                         context,
//               //                         MaterialPageRoute(
//               //                             builder: (__) => LoanEnquiryScreen(
//               //                                 foundCustomer)));
//               //                   } else if (serviceType ==
//               //                       Constants.DO_LOAN_REPAYMENT) {
//               //                     Navigator.push(
//               //                         context,
//               //                         MaterialPageRoute(
//               //                             builder: (__) => LoanRepaymentScreen(
//               //                                 foundCustomer)));
//               //                   } else if (serviceType ==
//               //                       Constants.DO_CREATE_LOAN) {
//               //                     LoanApplicationParams params = LoanApplicationParams(customerNumber: foundCustomer!.id, maxLendingAmount: foundCustomer!.lendingValue);
//               //                     Navigator.push(
//               //                         context,
//               //                         MaterialPageRoute(
//               //                             builder: (__) =>
//               //                                 LoanApplicationScreen(
//               //                                     params,Constants.GET_LOAN_INFO)));
//               //                   }
//               //                 }
//               //               });
//               //             },
//               //             child: ListTile(
//               //               leading: const Icon(
//               //                 Icons.account_circle_outlined,
//               //                 size: 45,
//               //               ),
//               //               title: Text(filteredItems[index].name),
//               //               isThreeLine: true,
//               //               subtitle: Text(
//               //                   "Id number: ${filteredItems[index].nationalId} \nPhone number: ${filteredItems[index].phoneNumber}"),
//               //               visualDensity: const VisualDensity(
//               //                   horizontal: -4, vertical: -4),
//               //               dense: false,
//               //               contentPadding: const EdgeInsets.symmetric(
//               //                   vertical: 3, horizontal: 10),
//               //               shape: RoundedRectangleBorder(
//               //                 borderRadius: BorderRadius.circular(8),
//               //                 side: const BorderSide(
//               //                   color: Color.fromRGBO(0, 0, 235, 0.11),
//               //                 ),
//               //               ),
//               //             ),
//               //           ),
//               //         ],
//               //       ),
//               //     ),
//               //   ),
//               // )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
