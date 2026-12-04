// import 'dart:async';
// import 'dart:convert';
//
// import 'package:animated_custom_dropdown/custom_dropdown.dart';
// import 'package:nawiriapp/core/models/loan_wf.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:form_builder_validators/form_builder_validators.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../core/constants/Constants.dart';
// import '../../../core/encryption/encryption.dart';
// import '../../../features/products/model/loan_product.dart';
// import '../../../core/themes/app_theme.dart';
// import '../../../core/utils/utils.dart';
// import '../../../helpers/build_input_decoration.dart';
// import '../../../helpers/custom_flat_button.dart';
//
// class LoanRTOScreen extends StatefulWidget {
//   int customer;
//   LoanRTOScreen(this.customer, {super.key});
//
//   @override
//   State<LoanRTOScreen> createState() => _LoanRTOScreenState();
// }
//
// class _LoanRTOScreenState extends State<LoanRTOScreen> {
//   List<LoanProduct> products = [];
//   List<String> loanProductNames = [];
//   LoanWF? currentLoan;
//   bool fetchingChoices = true;
//   int currentStep = 0;
//
//   TextEditingController titlesCtrl = TextEditingController();
//
//   TextEditingController loanProductController = TextEditingController();
//   TextEditingController commentCtrl = TextEditingController();
//   TextEditingController custNumberCtrl = TextEditingController();
//   TextEditingController phoneCtrl = TextEditingController();
//   TextEditingController termValueController = TextEditingController();
//   TextEditingController termCodeCtrl = TextEditingController();
//   TextEditingController nationalIdCtrl = TextEditingController();
//   TextEditingController amountController = TextEditingController();
//   bool _isLoading = false;
//
//   String productCode = "";
//
//   final _formKey2 = GlobalKey<FormBuilderState>();
//
//   String dob = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   String addressFromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
//
//   String workflowID = "";
//
//   final bool _spouseNameVisible = false;
//
//   bool showButtons = false;
//
//   bool _doingAction = false;
//   bool _rto = false;
//   bool _decline = false;
//
//   var userName;
//
//   Future<void> fetchUser() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       userName = prefs.getString('agent_name') ?? '';
//     });
//   }
//
//   // Future<List<LoanProduct>> getLoanAccounts() async {
//   //   final prefs = await SharedPreferences.getInstance();
//   //   String? loanProductsJson = prefs.getString('loanProducts');
//   //   print("loanProducts $loanProductsJson");
//   //   List<LoanProduct> loanProducts = [];
//   //   if (loanProductsJson != null) {
//   //     List<Map<String, dynamic>> loanProductJsonList =
//   //         List<Map<String, dynamic>>.from(json.decode(loanProductsJson));
//   //
//   //     loanProducts = loanProductJsonList
//   //         .map((json) => LoanProduct.fromJson(json))
//   //         .toList();
//   //   }
//   //
//   //   return loanProducts;
//   // }
//
//   Future<String> _getWFId() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String wfIdFromPrefs = prefs.getString("loan_wf_id") ??
//         ''; // Use an empty string as a default value
//     return wfIdFromPrefs;
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchUser();
//     //
//     // getLoanAccounts().then((value) {
//     //   setState(() {
//     //     products = value;
//     //     loanProductNames = products
//     //         .map((loanProduct) => loanProduct.productDescription)
//     //         .toList();
//     //   });
//     //   _getWFId().then((value) {
//     //     setState(() {
//     //       workflowID = value;
//     //     });
//     //
//     //     fetchLoanApprovalListItem(value).then((value) {
//     //       print("done ");
//     //       setState(() {
//     //         currentLoan = value;
//     //
//     //         titlesCtrl = TextEditingController(text: currentLoan?.name);
//     //
//     //         // Ensure current loan's product description is in the dropdown list
//     //         // (API uses DESCRIPTION; cached products use LOAN_PRODUCT_DESC - may differ)
//     //         final desc = currentLoan?.description ?? '';
//     //         if (desc.isNotEmpty && !loanProductNames.contains(desc)) {
//     //           final termVal = int.tryParse(currentLoan?.termValue ?? '0') ?? 0;
//     //           products.insert(
//     //               0,
//     //               LoanProduct(
//     //                 productCode: currentLoan?.productCode ?? '',
//     //                 termCode: currentLoan!.termCode,
//     //                 termValue: termVal,
//     //                 productDescription: desc,
//     //               ));
//     //           loanProductNames.insert(0, desc);
//     //         }
//     //
//     //         loanProductController =
//     //             TextEditingController(text: currentLoan?.description ?? '');
//     //         termValueController =
//     //             TextEditingController(text: currentLoan?.termValue ?? '');
//     //         termCodeCtrl =
//     //             TextEditingController(text: currentLoan?.termCode ?? '');
//     //         productCode = currentLoan?.productCode ?? '';
//     //         nationalIdCtrl =
//     //             TextEditingController(text: currentLoan?.customerIdNo);
//     //         phoneCtrl = TextEditingController(text: currentLoan?.phoneNumber);
//     //         amountController = TextEditingController(text: currentLoan?.amount);
//     //         custNumberCtrl =
//     //             TextEditingController(text: currentLoan?.customerNo);
//     //         amountController = TextEditingController(text: currentLoan?.amount);
//     //
//     //         fetchingChoices = false;
//     //       });
//     //     });
//     //   });
//     // });
//     //
//     // _startInactivityTimer();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       child: Scaffold(
//           appBar: AppBar(
//               backgroundColor: Colors.white,
//               elevation: 0,
//               title: Text(
//                 "RTO Loan",
//                 style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                     fontWeight: FontWeight.w500,
//                     color: const Color.fromRGBO(0, 82, 180, 1),
//                     fontSize: 18),
//                 textAlign: TextAlign.start,
//               ),
//               leading: IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   icon: const Icon(Icons.arrow_back_sharp,
//                       color: AppTheme.buttonColor)),
//               actions: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 15.0, right: 10.0),
//                   child: Text(
//                     "${currentLoan != null ? currentLoan?.status : ""}",
//                     style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black54),
//                   ),
//                 ),
//               ],
//               systemOverlayStyle: const SystemUiOverlayStyle(
//                 statusBarColor: Colors.white,
//                 statusBarIconBrightness: Brightness.dark,
//               )),
//           body: GestureDetector(
//             child: Theme(
//               data: Theme.of(context).copyWith(
//                   colorScheme:
//                       const ColorScheme.light(primary: AppTheme.buttonColor)),
//               child: fetchingChoices
//                   ? const Center(
//                       child: SizedBox(
//                         height: 30,
//                         width: 30,
//                         child: CircularProgressIndicator(
//                           color: AppTheme.primaryColor,
//                           strokeWidth: 2.0,
//                         ),
//                       ),
//                     )
//                   : Stepper(
//                       type: StepperType.vertical,
//                       steps: getSteps(),
//                       currentStep: currentStep,
//                       onStepContinue: () async {
//                         final isLastStep = currentStep == getSteps().length - 1;
//
//                         if (isLastStep) {
//                           print("End");
//                         }
//                       },
//                       onStepTapped: (step) async {
//                         setState(() => currentStep = step);
//                         final isLastStep = currentStep == getSteps().length - 1;
//
//                         // if(isLastStep){
//                         //   if(currentLoan!.status != "APPROVED"){
//                         //     setState(() {
//                         //       showButtons = true;
//                         //     });
//                         //   }
//                         //   print("Done completed");
//                         // } else {
//                         //   setState(() {
//                         //     showButtons = false;
//                         //   });
//                         // }
//                       },
//                       onStepCancel: currentStep == 0
//                           ? null
//                           : () => setState(() => currentStep -= 1),
//                       controlsBuilder:
//                           (BuildContext context, ControlsDetails details) {
//                         return showButtons
//                             ? Padding(
//                                 padding:
//                                     const EdgeInsets.only(top: 40, bottom: 20),
//                                 child: Column(
//                                   children: [
//                                     const Padding(
//                                       padding: EdgeInsets.only(left: 8),
//                                       child: Text(
//                                         "Administration ",
//                                         textAlign: TextAlign.start,
//                                         style: TextStyle(
//                                             color: AppTheme.buttonColor,
//                                             fontWeight: FontWeight.w600,
//                                             fontSize: 18),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 10),
//                                     const Row(
//                                       children: [
//                                         Padding(
//                                           padding: EdgeInsets.only(left: 8),
//                                           child: Text(
//                                             "Comment ",
//                                             textAlign: TextAlign.start,
//                                           ),
//                                         ),
//                                         Padding(
//                                           padding: EdgeInsets.only(bottom: 3),
//                                           child: Text(
//                                             "*",
//                                             style: TextStyle(color: Colors.red),
//                                             textAlign: TextAlign.start,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 4),
//                                     FormBuilderTextField(
//                                       cursorColor: Colors.black,
//                                       name: 'comment',
//                                       controller: commentCtrl,
//                                       decoration: buildInputDecoration(
//                                         context,
//                                         inputLabel: "",
//                                         inputHint: '',
//                                         backgroundColor: const Color.fromRGBO(
//                                             253, 253, 255, 1),
//                                         borderColor:
//                                             const Color.fromRGBO(0, 0, 235, 0.11),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 20),
//                                     Row(
//                                       children: [
//                                         _doingAction
//                                             ? const Expanded(
//                                                 child: Center(
//                                                   child: SizedBox(
//                                                     height: 20,
//                                                     width: 20,
//                                                     child:
//                                                         CircularProgressIndicator(
//                                                       color:
//                                                           AppTheme.primaryColor,
//                                                       strokeWidth: 2.0,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               )
//                                             : Expanded(
//                                                 child: ElevatedButton(
//                                                   style: ElevatedButton.styleFrom(
//                                                       backgroundColor:
//                                                           Colors.green),
//                                                   onPressed: () async {
//                                                     setState(() {
//                                                       _doingAction = true;
//                                                     });
//                                                     if (commentCtrl
//                                                         .value.text.isEmpty) {
//                                                       setState(() {
//                                                         _doingAction = false;
//                                                       });
//                                                       FocusScope.of(context)
//                                                           .unfocus();
//
//                                                       _showSnackBar(context,
//                                                           "Please enter a comment.");
//                                                       return;
//                                                     }
//                                                     String? deviceId;
//
//                                                     String tranId = DateTime.now()
//                                                         .millisecondsSinceEpoch
//                                                         .toString();
//                                                     if (kIsWeb) {
//                                                       deviceId =
//                                                           "UE1A.230829.030";
//                                                     } else {
//                                                       deviceId =
//                                                           getDeviceIdSync();
//                                                     }
//
//                                                     String? encryptedId =
//                                                         EICrypt.encrypt(
//                                                             deviceId!);
//                                                     print(
//                                                         "Encrypted id : $encryptedId");
//                                                     var client = http.Client();
//
//                                                     try {
//                                                       print(
//                                                           "${currentLoan?.productCode} ${termValueController.value.text}");
//                                                       var response = await client
//                                                           .post(
//                                                               Uri.parse(
//                                                                   Constants.url),
//                                                               headers: {
//                                                                 "Content-Type":
//                                                                     "application/json"
//                                                               },
//                                                               body: jsonEncode({
//                                                                 Constants
//                                                                         .OPERATION:
//                                                                     Constants
//                                                                         .DO_CREATE_LOAN,
//                                                                 Constants.TRAN_ID:
//                                                                     tranId,
//                                                                 Constants
//                                                                         .DEVICE_ID:
//                                                                     encryptedId,
//                                                                 Constants
//                                                                         .USERNAME:
//                                                                     userName,
//                                                                 "ACTION":
//                                                                     currentLoan
//                                                                         ?.action,
//                                                                 "WORKFLOW_ID":
//                                                                     workflowID,
//                                                                 "COMMENT":
//                                                                     commentCtrl
//                                                                         .value
//                                                                         .text,
//                                                                 Constants
//                                                                         .CUSTOMER_NO:
//                                                                     currentLoan
//                                                                         ?.customerNo,
//                                                                 Constants
//                                                                         .TRAN_AMOUNT:
//                                                                     EICrypt.encrypt(
//                                                                         amountController
//                                                                             .value
//                                                                             .text),
//                                                                 "TERM_VALUE":
//                                                                     termValueController
//                                                                         .value
//                                                                         .text,
//                                                                 "TERM_CODE":
//                                                                     termCodeCtrl
//                                                                         .value
//                                                                         .text,
//                                                                 Constants
//                                                                         .LOAN_PRODUCT_CODE:
//                                                                     currentLoan
//                                                                         ?.productCode,
//                                                                 "STATUS": "RTO"
//                                                               }))
//                                                           .timeout(
//                                                               const Duration(
//                                                                   seconds: 155),
//                                                               onTimeout: () {
//                                                         print("timeout");
//                                                         setState(() {
//                                                           _doingAction = false;
//                                                         });
//                                                         showDialog(
//                                                           context: this.context,
//                                                           barrierDismissible:
//                                                               false,
//                                                           builder: (context) =>
//                                                               AlertDialog(
//                                                             elevation: 6,
//                                                             title: const Text(
//                                                               'Connection Error',
//                                                               textAlign: TextAlign
//                                                                   .center,
//                                                             ),
//                                                             contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         45,
//                                                                     vertical: 20),
//                                                             content: Container(
//                                                               child: const Text(
//                                                                   "Please check your internet and retry"),
//                                                             ),
//                                                             actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                 child:
//                                                                     CustomFlatButton(
//                                                                         onPressed:
//                                                                             () {
//                                                                           Navigator.of(context)
//                                                                               .pop();
//                                                                         },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                               )
//                                                             ],
//                                                           ),
//                                                         );
//                                                         throw Exception(
//                                                             "Internet error");
//                                                       });
//
//                                                       // print("Response ${response.body}");
//                                                       print(
//                                                           "Request: \n Workflow ID $workflowID\n Action ${currentLoan!.action}");
//
//                                                       if (response.statusCode !=
//                                                           200) {
//                                                         //return false;
//                                                         print(response.body
//                                                             .toString());
//                                                         //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                         setState(() {
//                                                           _doingAction = false;
//                                                         });
//                                                         showDialog(
//                                                           context: this.context,
//                                                           barrierDismissible:
//                                                               false,
//                                                           builder: (context) =>
//                                                               AlertDialog(
//                                                             elevation: 6,
//                                                             title: const Text(
//                                                               'Error',
//                                                               textAlign: TextAlign
//                                                                   .center,
//                                                             ),
//                                                             contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         45,
//                                                                     vertical: 20),
//                                                             content: Container(
//                                                               child: const Text(
//                                                                   "Error performing action. Please retry."),
//                                                             ),
//                                                             actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                 child:
//                                                                     CustomFlatButton(
//                                                                         onPressed:
//                                                                             () {
//                                                                           Navigator.of(context)
//                                                                               .pop();
//                                                                         },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                               )
//                                                             ],
//                                                           ),
//                                                         );
//                                                       } else {
//                                                         var decodedResponse =
//                                                             jsonDecode(utf8.decode(
//                                                                     response
//                                                                         .bodyBytes))
//                                                                 as Map;
//                                                         var responseCode =
//                                                             decodedResponse[
//                                                                     'RESPONSE_CODE']
//                                                                 as String;
//                                                         //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                         print(
//                                                             "Response code : $responseCode");
//
//                                                         setState(() {
//                                                           _doingAction = false;
//                                                         });
//                                                         if (responseCode ==
//                                                             Constants
//                                                                 .XAPI_APPROVED) {
//                                                           showDialog(
//                                                             context: this.context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Success',
//                                                                 textAlign:
//                                                                     TextAlign
//                                                                         .center,
//                                                               ),
//                                                               contentPadding:
//                                                                   const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           45,
//                                                                       vertical:
//                                                                           20),
//                                                               actions: <Widget>[
//                                                                 Padding(
//                                                                   padding: const EdgeInsets
//                                                                       .only(
//                                                                       top: 15.0,
//                                                                       bottom: 30,
//                                                                       right: 30,
//                                                                       left: 30),
//                                                                   child:
//                                                                       CustomFlatButton(
//                                                                           onPressed:
//                                                                               () {
//                                                                             Navigator.of(context)
//                                                                                 .pushNamed("/list/approve/loan");
//                                                                           },
//                                                                           color: AppTheme
//                                                                               .buttonColor,
//                                                                           text:
//                                                                               "Continue"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         } else {
//                                                           showDialog(
//                                                             context: context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Error',
//                                                                 textAlign:
//                                                                     TextAlign
//                                                                         .center,
//                                                               ),
//                                                               contentPadding:
//                                                                   const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           45,
//                                                                       vertical:
//                                                                           20),
//                                                               content: SizedBox(
//                                                                 width: MediaQuery.of(
//                                                                             context)
//                                                                         .size
//                                                                         .width *
//                                                                     .6,
//                                                                 child: Column(
//                                                                   mainAxisAlignment:
//                                                                       MainAxisAlignment
//                                                                           .center,
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Text(
//                                                                       decodedResponse[
//                                                                               'RESPONSE_MSG']
//                                                                           as String,
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 10,
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                               actions: <Widget>[
//                                                                 Padding(
//                                                                   padding: const EdgeInsets
//                                                                       .only(
//                                                                       top: 15.0,
//                                                                       bottom: 30,
//                                                                       right: 30,
//                                                                       left: 30),
//                                                                   child: CustomFlatButton(
//                                                                       onPressed:
//                                                                           () => {
//                                                                                 Navigator.of(context).pop()
//                                                                               },
//                                                                       color: AppTheme
//                                                                           .buttonColor,
//                                                                       text:
//                                                                           "Retry"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         }
//                                                       }
//
//                                                       print(response.body
//                                                           .toString());
//                                                       //return false;
//                                                     } on Exception catch (_, exce) {
//                                                       throw Exception(exce);
//                                                     } finally {
//                                                       client.close();
//                                                     }
//                                                   },
//                                                   child:
//                                                       Text(currentLoan!.action),
//                                                 ),
//                                               ),
//                                         const SizedBox(
//                                           width: 10,
//                                         ),
//                                         _rto
//                                             ? const Expanded(
//                                                 child: Center(
//                                                   child: SizedBox(
//                                                     height: 20,
//                                                     width: 20,
//                                                     child:
//                                                         CircularProgressIndicator(
//                                                       color:
//                                                           AppTheme.primaryColor,
//                                                       strokeWidth: 2.0,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               )
//                                             : Expanded(
//                                                 child: ElevatedButton(
//                                                   onPressed: () async {
//                                                     setState(() {
//                                                       _rto = true;
//                                                     });
//                                                     if (commentCtrl
//                                                         .value.text.isEmpty) {
//                                                       setState(() {
//                                                         _rto = false;
//                                                       });
//                                                       FocusScope.of(context)
//                                                           .unfocus();
//
//                                                       _showSnackBar(context,
//                                                           "Please enter a comment.");
//                                                       return;
//                                                     }
//                                                     String? deviceId;
//
//                                                     String tranId = DateTime.now()
//                                                         .millisecondsSinceEpoch
//                                                         .toString();
//                                                     if (kIsWeb) {
//                                                       deviceId =
//                                                           "UE1A.230829.030";
//                                                     } else {
//                                                       deviceId =
//                                                           getDeviceIdSync();
//                                                     }
//                                                     String? encryptedId =
//                                                         EICrypt.encrypt(
//                                                             deviceId!);
//                                                     print(
//                                                         "Encrypted id : $encryptedId");
//                                                     var client = http.Client();
//
//                                                     try {
//                                                       var response = await client
//                                                           .post(
//                                                               Uri.parse(
//                                                                   Constants.url),
//                                                               headers: {
//                                                                 "Content-Type":
//                                                                     "application/json"
//                                                               },
//                                                               body: jsonEncode({
//                                                                 Constants
//                                                                         .OPERATION:
//                                                                     Constants
//                                                                         .DO_CREATE_LOAN,
//                                                                 Constants.TRAN_ID:
//                                                                     tranId,
//                                                                 Constants
//                                                                         .DEVICE_ID:
//                                                                     encryptedId,
//                                                                 Constants
//                                                                         .USERNAME:
//                                                                     userName,
//                                                                 "ACTION": "RTO",
//                                                                 "WORKFLOW_ID":
//                                                                     workflowID,
//                                                                 "COMMENT":
//                                                                     commentCtrl
//                                                                         .value
//                                                                         .text,
//                                                               }))
//                                                           .timeout(
//                                                               const Duration(
//                                                                   seconds: 155),
//                                                               onTimeout: () {
//                                                         print("timeout");
//                                                         setState(() {
//                                                           _rto = false;
//                                                         });
//                                                         showDialog(
//                                                           context: this.context,
//                                                           barrierDismissible:
//                                                               false,
//                                                           builder: (context) =>
//                                                               AlertDialog(
//                                                             elevation: 6,
//                                                             title: const Text(
//                                                               'Connection Error',
//                                                               textAlign: TextAlign
//                                                                   .center,
//                                                             ),
//                                                             contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         45,
//                                                                     vertical: 20),
//                                                             content: Container(
//                                                               child: const Text(
//                                                                   "Please check your internet and retry"),
//                                                             ),
//                                                             actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                 child:
//                                                                     CustomFlatButton(
//                                                                         onPressed:
//                                                                             () {
//                                                                           Navigator.of(context)
//                                                                               .pop();
//                                                                         },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                               )
//                                                             ],
//                                                           ),
//                                                         );
//                                                         throw Exception(
//                                                             "Internet error");
//                                                       });
//
//                                                       // print("Response ${response.body}");
//                                                       print(
//                                                           "Request: \n Workflow ID $workflowID\n Action ${currentLoan!.action}");
//
//                                                       if (response.statusCode !=
//                                                           200) {
//                                                         //return false;
//                                                         print(response.body
//                                                             .toString());
//                                                         //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                         setState(() {
//                                                           _rto = false;
//                                                         });
//                                                         showDialog(
//                                                           context: this.context,
//                                                           barrierDismissible:
//                                                               false,
//                                                           builder: (context) =>
//                                                               AlertDialog(
//                                                             elevation: 6,
//                                                             title: const Text(
//                                                               'Error',
//                                                               textAlign: TextAlign
//                                                                   .center,
//                                                             ),
//                                                             contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         45,
//                                                                     vertical: 20),
//                                                             content: Container(
//                                                               child: const Text(
//                                                                   "Error performing action. Please retry."),
//                                                             ),
//                                                             actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                 child:
//                                                                     CustomFlatButton(
//                                                                         onPressed:
//                                                                             () {
//                                                                           Navigator.of(context)
//                                                                               .pop();
//                                                                         },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                               )
//                                                             ],
//                                                           ),
//                                                         );
//                                                       } else {
//                                                         var decodedResponse =
//                                                             jsonDecode(utf8.decode(
//                                                                     response
//                                                                         .bodyBytes))
//                                                                 as Map;
//                                                         var responseCode =
//                                                             decodedResponse[
//                                                                     'RESPONSE_CODE']
//                                                                 as String;
//                                                         //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                         print(
//                                                             "Response code : $responseCode");
//
//                                                         setState(() {
//                                                           _rto = false;
//                                                         });
//                                                         if (responseCode ==
//                                                             Constants
//                                                                 .XAPI_APPROVED) {
//                                                           showDialog(
//                                                             context: this.context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Success',
//                                                                 textAlign:
//                                                                     TextAlign
//                                                                         .center,
//                                                               ),
//                                                               contentPadding:
//                                                                   const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           45,
//                                                                       vertical:
//                                                                           20),
//                                                               actions: <Widget>[
//                                                                 Padding(
//                                                                   padding: const EdgeInsets
//                                                                       .only(
//                                                                       top: 15.0,
//                                                                       bottom: 30,
//                                                                       right: 30,
//                                                                       left: 30),
//                                                                   child:
//                                                                       CustomFlatButton(
//                                                                           onPressed:
//                                                                               () {
//                                                                             Navigator.of(context)
//                                                                                 .pushNamed("/list/approve/loan");
//                                                                           },
//                                                                           color: AppTheme
//                                                                               .buttonColor,
//                                                                           text:
//                                                                               "Continue"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         } else {
//                                                           showDialog(
//                                                             context: context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Error',
//                                                                 textAlign:
//                                                                     TextAlign
//                                                                         .center,
//                                                               ),
//                                                               contentPadding:
//                                                                   const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           45,
//                                                                       vertical:
//                                                                           20),
//                                                               content: SizedBox(
//                                                                 width: MediaQuery.of(
//                                                                             context)
//                                                                         .size
//                                                                         .width *
//                                                                     .6,
//                                                                 child: Column(
//                                                                   mainAxisAlignment:
//                                                                       MainAxisAlignment
//                                                                           .center,
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Text(
//                                                                       decodedResponse[
//                                                                               'RESPONSE_MSG']
//                                                                           as String,
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 10,
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                               actions: <Widget>[
//                                                                 Padding(
//                                                                   padding: const EdgeInsets
//                                                                       .only(
//                                                                       top: 15.0,
//                                                                       bottom: 30,
//                                                                       right: 30,
//                                                                       left: 30),
//                                                                   child: CustomFlatButton(
//                                                                       onPressed:
//                                                                           () => {
//                                                                                 Navigator.of(context).pop()
//                                                                               },
//                                                                       color: AppTheme
//                                                                           .buttonColor,
//                                                                       text:
//                                                                           "Retry"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         }
//                                                       }
//
//                                                       print(response.body
//                                                           .toString());
//                                                       //return false;
//                                                     } on Exception catch (_, exce) {
//                                                       throw Exception(exce);
//                                                     } finally {
//                                                       client.close();
//                                                     }
//                                                   },
//                                                   child: const Text("RTO"),
//                                                 ),
//                                               ),
//                                         const SizedBox(
//                                           width: 10,
//                                         ),
//                                         _decline
//                                             ? const Expanded(
//                                                 child: Center(
//                                                   child: SizedBox(
//                                                     height: 20,
//                                                     width: 20,
//                                                     child:
//                                                         CircularProgressIndicator(
//                                                       color:
//                                                           AppTheme.primaryColor,
//                                                       strokeWidth: 2.0,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               )
//                                             : Expanded(
//                                                 child: ElevatedButton(
//                                                   style: ElevatedButton.styleFrom(
//                                                       backgroundColor:
//                                                           Colors.red),
//                                                   onPressed: () async {
//                                                     setState(() {
//                                                       _decline = true;
//                                                     });
//                                                     if (commentCtrl
//                                                         .value.text.isEmpty) {
//                                                       setState(() {
//                                                         _decline = false;
//                                                       });
//                                                       FocusScope.of(context)
//                                                           .unfocus();
//
//                                                       _showSnackBar(context,
//                                                           "Please enter a comment.");
//                                                       return;
//                                                     }
//                                                     String? deviceId;
//
//                                                     String tranId = DateTime.now()
//                                                         .millisecondsSinceEpoch
//                                                         .toString();
//                                                     if (kIsWeb) {
//                                                       deviceId =
//                                                           "UE1A.230829.030";
//                                                     } else {
//                                                       deviceId =
//                                                           getDeviceIdSync();
//                                                     }
//                                                     String? encryptedId =
//                                                         EICrypt.encrypt(
//                                                             deviceId!);
//                                                     print(
//                                                         "Encrypted id : $encryptedId");
//                                                     var client = http.Client();
//
//                                                     try {
//                                                       var response = await client
//                                                           .post(
//                                                               Uri.parse(
//                                                                   Constants.url),
//                                                               headers: {
//                                                                 "Content-Type":
//                                                                     "application/json"
//                                                               },
//                                                               body: jsonEncode({
//                                                                 Constants
//                                                                         .OPERATION:
//                                                                     Constants
//                                                                         .DO_CREATE_LOAN,
//                                                                 Constants.TRAN_ID:
//                                                                     tranId,
//                                                                 Constants
//                                                                         .DEVICE_ID:
//                                                                     encryptedId,
//                                                                 Constants
//                                                                         .USERNAME:
//                                                                     userName,
//                                                                 "ACTION":
//                                                                     "DECLINE",
//                                                                 "WORKFLOW_ID":
//                                                                     workflowID,
//                                                                 "COMMENT":
//                                                                     commentCtrl
//                                                                         .value
//                                                                         .text,
//                                                               }))
//                                                           .timeout(
//                                                               const Duration(
//                                                                   seconds: 155),
//                                                               onTimeout: () {
//                                                         print("timeout");
//                                                         setState(() {
//                                                           _decline = false;
//                                                         });
//                                                         showDialog(
//                                                           context: this.context,
//                                                           barrierDismissible:
//                                                               false,
//                                                           builder: (context) =>
//                                                               AlertDialog(
//                                                             elevation: 6,
//                                                             title: const Text(
//                                                               'Connection Error',
//                                                               textAlign: TextAlign
//                                                                   .center,
//                                                             ),
//                                                             contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         45,
//                                                                     vertical: 20),
//                                                             content: Container(
//                                                               child: const Text(
//                                                                   "Please check your internet and retry"),
//                                                             ),
//                                                             actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                 child:
//                                                                     CustomFlatButton(
//                                                                         onPressed:
//                                                                             () {
//                                                                           Navigator.of(context)
//                                                                               .pop();
//                                                                         },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                               )
//                                                             ],
//                                                           ),
//                                                         );
//                                                         throw Exception(
//                                                             "Internet error");
//                                                       });
//
//                                                       // print("Response ${response.body}");
//                                                       print(
//                                                           "Request: \n Workflow ID $workflowID\n Action ${currentLoan!.action}");
//
//                                                       if (response.statusCode !=
//                                                           200) {
//                                                         //return false;
//                                                         print(response.body
//                                                             .toString());
//                                                         //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                         setState(() {
//                                                           _decline = false;
//                                                         });
//                                                         showDialog(
//                                                           context: this.context,
//                                                           barrierDismissible:
//                                                               false,
//                                                           builder: (context) =>
//                                                               AlertDialog(
//                                                             elevation: 6,
//                                                             title: const Text(
//                                                               'Error',
//                                                               textAlign: TextAlign
//                                                                   .center,
//                                                             ),
//                                                             contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal:
//                                                                         45,
//                                                                     vertical: 20),
//                                                             content: Container(
//                                                               child: const Text(
//                                                                   "Error performing action. Please retry."),
//                                                             ),
//                                                             actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                 child:
//                                                                     CustomFlatButton(
//                                                                         onPressed:
//                                                                             () {
//                                                                           Navigator.of(context)
//                                                                               .pop();
//                                                                         },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                               )
//                                                             ],
//                                                           ),
//                                                         );
//                                                       } else {
//                                                         var decodedResponse =
//                                                             jsonDecode(utf8.decode(
//                                                                     response
//                                                                         .bodyBytes))
//                                                                 as Map;
//                                                         var responseCode =
//                                                             decodedResponse[
//                                                                     'RESPONSE_CODE']
//                                                                 as String;
//                                                         //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                         print(
//                                                             "Response code : $responseCode");
//
//                                                         setState(() {
//                                                           _decline = false;
//                                                         });
//                                                         if (responseCode ==
//                                                             Constants
//                                                                 .XAPI_APPROVED) {
//                                                           showDialog(
//                                                             context: this.context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Success',
//                                                                 textAlign:
//                                                                     TextAlign
//                                                                         .center,
//                                                               ),
//                                                               contentPadding:
//                                                                   const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           45,
//                                                                       vertical:
//                                                                           20),
//                                                               actions: <Widget>[
//                                                                 Padding(
//                                                                   padding: const EdgeInsets
//                                                                       .only(
//                                                                       top: 15.0,
//                                                                       bottom: 30,
//                                                                       right: 30,
//                                                                       left: 30),
//                                                                   child:
//                                                                       CustomFlatButton(
//                                                                           onPressed:
//                                                                               () {
//                                                                             Navigator.of(context)
//                                                                                 .pushNamed("/list/approve/loan");
//                                                                           },
//                                                                           color: AppTheme
//                                                                               .buttonColor,
//                                                                           text:
//                                                                               "Continue"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         } else {
//                                                           showDialog(
//                                                             context: context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Error',
//                                                                 textAlign:
//                                                                     TextAlign
//                                                                         .center,
//                                                               ),
//                                                               contentPadding:
//                                                                   const EdgeInsets
//                                                                       .symmetric(
//                                                                       horizontal:
//                                                                           45,
//                                                                       vertical:
//                                                                           20),
//                                                               content: SizedBox(
//                                                                 width: MediaQuery.of(
//                                                                             context)
//                                                                         .size
//                                                                         .width *
//                                                                     .6,
//                                                                 child: Column(
//                                                                   mainAxisAlignment:
//                                                                       MainAxisAlignment
//                                                                           .center,
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Text(
//                                                                       decodedResponse[
//                                                                               'RESPONSE_MSG']
//                                                                           as String,
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 10,
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                               actions: <Widget>[
//                                                                 Padding(
//                                                                   padding: const EdgeInsets
//                                                                       .only(
//                                                                       top: 15.0,
//                                                                       bottom: 30,
//                                                                       right: 30,
//                                                                       left: 30),
//                                                                   child: CustomFlatButton(
//                                                                       onPressed:
//                                                                           () => {
//                                                                                 Navigator.of(context).pop()
//                                                                               },
//                                                                       color: AppTheme
//                                                                           .buttonColor,
//                                                                       text:
//                                                                           "Retry"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         }
//                                                       }
//
//                                                       print(response.body
//                                                           .toString());
//                                                       //return false;
//                                                     } on Exception catch (_, exce) {
//                                                       throw Exception(exce);
//                                                     } finally {
//                                                       client.close();
//                                                     }
//                                                   },
//                                                   child: const Text("DECLINE"),
//                                                 ),
//                                               )
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             : Container();
//                       },
//                     ),
//             ),
//           )),
//     );
//   }
//
//   List<Step> getSteps() {
//     return [
//       Step(
//         state: currentStep > 0 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 0,
//         title: const Text("Customer Info "),
//         content: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const SizedBox(height: 10),
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "Name ",
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(bottom: 3),
//                     child: Text(
//                       "*",
//                       style: TextStyle(color: Colors.red),
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 4),
//               FormBuilderTextField(
//                 cursorColor: Colors.black,
//                 readOnly: true,
//                 name: 'title',
//                 controller: titlesCtrl,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: buildInputDecoration(
//                   context,
//                   inputLabel: "",
//                   inputHint: '',
//                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                 ),
//                 validator: FormBuilderValidators.compose([
//                   FormBuilderValidators.required(
//                       errorText: "Please enter first name"),
//                 ]),
//               ),
//               const SizedBox(height: 10),
//
//               //DATE OF BIRTH
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "Customer Number ",
//                       style: TextStyle(color: AppTheme.buttonColor),
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(bottom: 1),
//                     child: Text(
//                       "*",
//                       style: TextStyle(color: Colors.red),
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 4),
//               FormBuilderTextField(
//                 cursorColor: Colors.black,
//                 readOnly: true,
//                 name: 'title',
//                 controller: custNumberCtrl,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: buildInputDecoration(
//                   context,
//                   inputLabel: "",
//                   inputHint: '',
//                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                 ),
//                 validator: FormBuilderValidators.compose([
//                   FormBuilderValidators.required(
//                       errorText: "Please enter first name"),
//                 ]),
//               ),
//               const SizedBox(height: 10),
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "Phone Number ",
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(bottom: 3),
//                     child: Text(
//                       "*",
//                       style: TextStyle(color: Colors.red),
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 4),
//               FormBuilderTextField(
//                 cursorColor: Colors.black,
//                 readOnly: true,
//                 name: 'title',
//                 controller: phoneCtrl,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: buildInputDecoration(
//                   context,
//                   inputLabel: "",
//                   inputHint: '',
//                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                 ),
//                 validator: FormBuilderValidators.compose([
//                   FormBuilderValidators.required(
//                       errorText: "Please enter first name"),
//                 ]),
//               ),
//               const SizedBox(height: 10),
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "National Id Number ",
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(bottom: 3),
//                     child: Text(
//                       "*",
//                       style: TextStyle(color: Colors.red),
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 4),
//               FormBuilderTextField(
//                 cursorColor: Colors.black,
//                 readOnly: true,
//                 name: 'title',
//                 controller: nationalIdCtrl,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: buildInputDecoration(
//                   context,
//                   inputLabel: "",
//                   inputHint: '',
//                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                 ),
//                 validator: FormBuilderValidators.compose([
//                   FormBuilderValidators.required(
//                       errorText: "Please enter first name"),
//                 ]),
//               ),
//               const SizedBox(height: 10),
//             ],
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 1 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 1,
//         title: const Text("Applied Loan Details "),
//         content: SafeArea(
//           child: SingleChildScrollView(
//             child: FormBuilder(
//               key: _formKey2,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 20),
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Loan Product ",
//                           style:
//                               TextStyle(color: Color.fromRGBO(20, 20, 43, 1)),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 1),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(8.0),
//                     ),
//                     child: loanProductNames.isEmpty
//                         // ?
//                     Padding(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 12, vertical: 16),
//                             child: Text(
//                               'No products available',
//                               style: TextStyle(
//                                 color: Colors.grey[600],
//                                 fontSize: 14,
//                               ),
//                             ),
//                           )
//                         // : CustomDropdown.search(
//                         //     hintText: 'Select product',
//                         //     items: loanProductNames,
//                         //     controller: loanProductController,
//                         //     selectedStyle:
//                         //         const TextStyle(fontWeight: FontWeight.normal),
//                         //     onChanged: (value) {
//                         //       final selectedProductIndex =
//                         //           loanProductNames.indexOf(value);
//                         //       if (selectedProductIndex != -1) {
//                         //         final selectedProduct =
//                         //             products[selectedProductIndex];
//                         //         var tCode = selectedProduct.termCode;
//                         //         var tValue =
//                         //             selectedProduct.termValue.toString();
//                         //         var pCode =
//                         //             selectedProduct.productCode.toString();
//                         //         print('Selected product: $tCode $tValue');
//                         //         setState(() {
//                         //           termCodeCtrl.text = tCode!;
//                         //           termValueController.text = tValue;
//                         //           productCode = pCode;
//                         //         });
//                         //       }
//                         //     },
//                         //   ),
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Row(
//                               children: [
//                                 Padding(
//                                   padding: EdgeInsets.only(left: 8),
//                                   child: Text(
//                                     "Term Code ",
//                                     style: TextStyle(color: Colors.black),
//                                     textAlign: TextAlign.start,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: const Color.fromRGBO(0, 0, 235, 0.11),
//                                   width: 1.0,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.0),
//                               ),
//                               child: FormBuilderTextField(
//                                 cursorColor: Colors.black,
//                                 name: 'term_code',
//                                 controller: termCodeCtrl,
//                                 readOnly: true,
//                                 decoration: buildInputDecoration(
//                                   context,
//                                   inputLabel: "",
//                                   inputHint: '',
//                                   backgroundColor:
//                                       const Color.fromRGBO(253, 253, 255, 1),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(width: 40),
//                       Expanded(
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Row(
//                               children: [
//                                 Padding(
//                                   padding: EdgeInsets.only(left: 8),
//                                   child: Text(
//                                     "Term Value ",
//                                     style: TextStyle(color: Colors.black),
//                                     textAlign: TextAlign.start,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: const Color.fromRGBO(0, 0, 235, 0.11),
//                                   width: 1.0,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.0),
//                               ),
//                               child: FormBuilderTextField(
//                                 cursorColor: Colors.black,
//                                 name: 'term_value',
//                                 readOnly: true,
//                                 controller: termValueController,
//                                 decoration: buildInputDecoration(
//                                   context,
//                                   inputLabel: "",
//                                   inputHint: '',
//                                   backgroundColor:
//                                       const Color.fromRGBO(253, 253, 255, 1),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 70),
//                   Column(
//                     children: [
//                       const Row(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Enter Amount ",
//                               style: TextStyle(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 16),
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(bottom: 1),
//                             child: Text(
//                               "*",
//                               style: TextStyle(color: Colors.red),
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 4),
//                       FormBuilderTextField(
//                         cursorColor: Colors.black,
//                         name: 'amount',
//                         keyboardType: TextInputType.number,
//                         controller: amountController,
//                         style: const TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.w700,
//                             fontSize: 40),
//                         textAlign: TextAlign.center,
//                         inputFormatters: const [
//                           //CurrencyInputFormatter()
//                         ],
//                         decoration: buildInputDecoration(
//                           context,
//                           inputLabel: "",
//                           inputHint: '',
//                           backgroundColor:
//                               const Color.fromRGBO(253, 253, 255, 1),
//                           borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                         ),
//                         validator: FormBuilderValidators.compose([
//                           FormBuilderValidators.required(),
//                         ]),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _isLoading
//                             ? const Center(
//                                 child: SizedBox(
//                                   height: 40,
//                                   width: 40,
//                                   child: CircularProgressIndicator(
//                                     color: Color.fromRGBO(0, 0, 191, 1),
//                                   ),
//                                 ),
//                               )
//                             : CustomFlatButton(
//                                 onPressed: () async {
//                                   if (_formKey2.currentState != null) {
//                                     _formKey2.currentState!.save();
//                                     if (_formKey2.currentState!.validate()) {
//                                       setState(() {
//                                         _isLoading = true;
//                                       });
//                                       String amount = _formKey2
//                                           .currentState!.value['amount'];
//
//                                       String? deviceId;
//
//                                       String tranId = DateTime.now()
//                                           .millisecondsSinceEpoch
//                                           .toString();
//                                       if (kIsWeb) {
//                                         deviceId = "UE1A.230829.030";
//                                       } else {
//                                         deviceId = getDeviceIdSync();
//                                       }
//
//                                       String? encryptedId =
//                                           EICrypt.encrypt(deviceId!);
//                                       print("Encrypted id : $encryptedId");
//                                       var client = http.Client();
//
//                                       try {
//                                         var response = await client
//                                             .post(Uri.parse(Constants.url),
//                                                 headers: {
//                                                   "Content-Type":
//                                                       "application/json"
//                                                 },
//                                                 body: jsonEncode({
//                                                   Constants.OPERATION:
//                                                       Constants.DO_CREATE_LOAN,
//                                                   Constants.TRAN_ID: tranId,
//                                                   Constants.DEVICE_ID:
//                                                       encryptedId,
//                                                   "ACTION": "SUBMIT",
//                                                   "AMOUNT": amount,
//                                                   "WORKFLOW_ID": workflowID,
//                                                   Constants.CUSTOMER_NO:
//                                                       widget.customer,
//                                                   Constants.USERNAME: userName,
//                                                   "TERM_VALUE":
//                                                       termValueController
//                                                           .value.text,
//                                                   "TERM_CODE":
//                                                       termCodeCtrl.value.text,
//                                                   "LOAN_PRODUCT_CODE":
//                                                       productCode,
//                                                   "STATUS": "RTO"
//                                                 }))
//                                             .timeout(
//                                                 const Duration(seconds: 155),
//                                                 onTimeout: () {
//                                           print("timeout");
//                                           setState(() {
//                                             _isLoading = false;
//                                           });
//                                           showDialog(
//                                             context: context,
//                                             barrierDismissible: false,
//                                             builder: (context) => AlertDialog(
//                                               elevation: 6,
//                                               title: const Text(
//                                                 'Connection Error',
//                                                 textAlign: TextAlign.center,
//                                               ),
//                                               contentPadding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 45,
//                                                       vertical: 20),
//                                               content: Container(
//                                                 child: const Text(
//                                                     "Please check your internet and retry"),
//                                               ),
//                                               actions: <Widget>[
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           top: 15.0,
//                                                           bottom: 30,
//                                                           right: 30,
//                                                           left: 30),
//                                                   child: CustomFlatButton(
//                                                       onPressed: () {
//                                                         Navigator.of(context)
//                                                             .pop();
//                                                       },
//                                                       color:
//                                                           AppTheme.buttonColor,
//                                                       text: "Retry"),
//                                                 )
//                                               ],
//                                             ),
//                                           );
//                                           throw Exception("Internet error");
//                                         });
//
//                                         // print("Response ${response.body}");
//                                         print(
//                                             "Request: \n product code $productCode\n Amount $amount");
//                                         if (response.statusCode != 200) {
//                                           //return false;
//                                           print(response.body.toString());
//                                           //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                           setState(() {
//                                             _isLoading = false;
//                                           });
//                                           showDialog(
//                                             context: context,
//                                             barrierDismissible: false,
//                                             builder: (context) => AlertDialog(
//                                               elevation: 6,
//                                               title: const Text(
//                                                 'Error',
//                                                 textAlign: TextAlign.center,
//                                               ),
//                                               contentPadding:
//                                                   const EdgeInsets.symmetric(
//                                                       horizontal: 45,
//                                                       vertical: 20),
//                                               content: Container(
//                                                 child: const Text(
//                                                     "Error performing action. Please retry."),
//                                               ),
//                                               actions: <Widget>[
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           top: 15.0,
//                                                           bottom: 30,
//                                                           right: 30,
//                                                           left: 30),
//                                                   child: CustomFlatButton(
//                                                       onPressed: () {
//                                                         Navigator.of(context)
//                                                             .pop();
//                                                       },
//                                                       color:
//                                                           AppTheme.buttonColor,
//                                                       text: "Retry"),
//                                                 )
//                                               ],
//                                             ),
//                                           );
//                                         } else {
//                                           var decodedResponse = jsonDecode(utf8
//                                                   .decode(response.bodyBytes))
//                                               as Map;
//                                           var responseCode =
//                                               decodedResponse['RESPONSE_CODE']
//                                                   as String;
//                                           //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                           print(
//                                               "Response code : $responseCode");
//
//                                           setState(() {
//                                             _isLoading = false;
//                                           });
//                                           if (responseCode ==
//                                               Constants.XAPI_APPROVED) {
//                                             showDialog(
//                                               context: context,
//                                               barrierDismissible: false,
//                                               builder: (context) => AlertDialog(
//                                                 elevation: 6,
//                                                 title: const Text(
//                                                   'Success',
//                                                   textAlign: TextAlign.center,
//                                                 ),
//                                                 contentPadding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 45,
//                                                         vertical: 20),
//                                                 actions: <Widget>[
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             top: 15.0,
//                                                             bottom: 30,
//                                                             right: 30,
//                                                             left: 30),
//                                                     child: CustomFlatButton(
//                                                         onPressed: () {
//                                                           Navigator.of(context)
//                                                               .pushNamed(
//                                                                   "/home");
//                                                         },
//                                                         color: AppTheme
//                                                             .buttonColor,
//                                                         text: "Continue"),
//                                                   )
//                                                 ],
//                                               ),
//                                             );
//                                           } else {
//                                             showDialog(
//                                               context: context,
//                                               barrierDismissible: false,
//                                               builder: (context) => AlertDialog(
//                                                 elevation: 6,
//                                                 title: const Text(
//                                                   'Error',
//                                                   textAlign: TextAlign.center,
//                                                 ),
//                                                 contentPadding:
//                                                     const EdgeInsets.symmetric(
//                                                         horizontal: 45,
//                                                         vertical: 20),
//                                                 content: SizedBox(
//                                                   width: MediaQuery.of(context)
//                                                           .size
//                                                           .width *
//                                                       .6,
//                                                   child: Column(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .center,
//                                                     mainAxisSize:
//                                                         MainAxisSize.min,
//                                                     children: [
//                                                       Text(
//                                                         decodedResponse[
//                                                                 'RESPONSE_MSG']
//                                                             as String,
//                                                       ),
//                                                       const SizedBox(
//                                                         height: 10,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                                 actions: <Widget>[
//                                                   Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             top: 15.0,
//                                                             bottom: 30,
//                                                             right: 30,
//                                                             left: 30),
//                                                     child: CustomFlatButton(
//                                                         onPressed: () => {
//                                                               Navigator.of(
//                                                                       context)
//                                                                   .pop()
//                                                             },
//                                                         color: AppTheme
//                                                             .buttonColor,
//                                                         text: "Retry"),
//                                                   )
//                                                 ],
//                                               ),
//                                             );
//                                           }
//                                         }
//
//                                         print(response.body.toString());
//                                         //return false;
//                                       } on Exception catch (_, exce) {
//                                         throw Exception(exce);
//                                       } finally {
//                                         client.close();
//                                       }
//                                       setState(() {
//                                         _isLoading = false;
//                                       });
//                                     }
//                                   }
//                                 },
//                                 color: AppTheme.buttonColor,
//                                 text: "Apply Loan",
//                               ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     ];
//   }
//
//   void _showSnackBar(BuildContext context, String message) {
//     final snackBar = SnackBar(
//       content: Text(message),
//       duration: const Duration(seconds: 3), // Adjust the duration as needed
//       action: SnackBarAction(
//         label: 'Close',
//         onPressed: () {
//           // Perform some action when the user presses the "Close" button.
//         },
//       ),
//     );
//
//     ScaffoldMessenger.of(context).showSnackBar(snackBar);
//   }
// }
