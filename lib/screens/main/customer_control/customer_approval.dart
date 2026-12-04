// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'dart:ui' as ui;
//
// import 'package:choice/choice.dart';
// import 'package:nawiriapp/core/models/app_customer.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:form_builder_validators/form_builder_validators.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:open_file/open_file.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../../core/constants/Constants.dart';
// import '../../../core/encryption/encryption.dart';
// import '../../../core/models/customer_wf_images.dart';
// import '../../../core/models/next_of_kin.dart';
// import '../../../core/themes/app_theme.dart';
// import '../../../core/utils/utils.dart';
// import '../../../helpers/build_input_decoration.dart';
// import '../../../helpers/custom_flat_button.dart';
//
// class CustomerApprovalScreen extends StatefulWidget {
//   const CustomerApprovalScreen({super.key});
//
//   @override
//   State<CustomerApprovalScreen> createState() => _CustomerApprovalScreenState();
// }
//
// class _CustomerApprovalScreenState extends State<CustomerApprovalScreen> {
//   AppCustomer? currentCustomer;
//   bool fetchingChoices = true;
//   int currentStep = 0;
//
//   String firstName = "";
//   TextEditingController fnameCtrl = TextEditingController();
//   String middleName = "";
//   TextEditingController mnameCtrl = TextEditingController();
//   String lastName = "";
//   TextEditingController lnameCtrl = TextEditingController();
//   String tin = "";
//   TextEditingController tinCtrl = TextEditingController();
//   String spouseName = "";
//   TextEditingController sNameCtrl = TextEditingController();
//   String phoneNumber = "";
//   TextEditingController phoneCtrl = TextEditingController();
//   String emailAddress = "";
//   TextEditingController eAddressCtrl = TextEditingController();
//   String currentHome = "";
//   TextEditingController cHomeCtrl = TextEditingController();
//   TextEditingController bAddressCtrl = TextEditingController();
//   TextEditingController bDescriptionCtrl = TextEditingController();
//   String poBox = "";
//   TextEditingController pBoxCtrl = TextEditingController();
//   String idNumber = "";
//   TextEditingController idNoCtrl = TextEditingController();
//   TextEditingController commentCtrl = TextEditingController();
//
//   TextEditingController titlesCtrl = TextEditingController();
//   TextEditingController genderCtrl = TextEditingController();
//   TextEditingController nationalityCtrl = TextEditingController();
//   TextEditingController mStatusCtrl = TextEditingController();
//   TextEditingController pTypesCtrl = TextEditingController();
//   TextEditingController aTypesCtrl = TextEditingController();
//   TextEditingController districtCtrl = TextEditingController();
//   TextEditingController cityCtrl = TextEditingController();
//   TextEditingController stateCtrl = TextEditingController();
//   TextEditingController countryCtrl = TextEditingController();
//   TextEditingController idTypesCtrl = TextEditingController();
//   TextEditingController mCampaignCtrl = TextEditingController();
//   TextEditingController oReasonCtrl = TextEditingController();
//   TextEditingController iSectorCtrl = TextEditingController();
//   TextEditingController tGroupCtrl = TextEditingController();
//   TextEditingController dTypesCtrl = TextEditingController();
//
//   TextEditingController collateralTypeCtrl = TextEditingController();
//   TextEditingController collateralMvalueCtrl = TextEditingController();
//   TextEditingController collateralFvalueCtrl = TextEditingController();
//   TextEditingController collateralLpercentageCtrl = TextEditingController();
//   TextEditingController collateralReferenceCtrl = TextEditingController();
//   TextEditingController collateralAddressCtrl = TextEditingController();
//   TextEditingController collateralTownCtrl = TextEditingController();
//   TextEditingController collateralCountyCtrl = TextEditingController();
//   TextEditingController collateralDistrictCtrl = TextEditingController();
//   TextEditingController collateralIdateCtrl = TextEditingController();
//   TextEditingController collateralVdateCtrl = TextEditingController();
//
//   TextEditingController kinFnameCtrl = TextEditingController();
//   TextEditingController kinMnameCtrl = TextEditingController();
//   TextEditingController kinLnameCtrl = TextEditingController();
//   TextEditingController kinRelCodeCtrl = TextEditingController();
//   TextEditingController kinPhoneCtrl = TextEditingController();
//   TextEditingController kinEmailCtrl = TextEditingController();
//   TextEditingController kinAddressCtrl = TextEditingController();
//   TextEditingController kinTownCtrl = TextEditingController();
//   TextEditingController kinCountyCtrl = TextEditingController();
//   //Credit Control Limit
//   TextEditingController lnProductCtrl = TextEditingController();
//   TextEditingController cctrlCtrl = TextEditingController();
//
//   final formKey = GlobalKey<FormBuilderState>();
//
//   String dob = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   String addressFromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
//
//   File? selectedPDF;
//   String? selectedPDFbase64String;
//   String? selectedPDFPath;
//   File? _capturedPhotoImage;
//   File? _capturedSignatureImage;
//   File? _capturedIdFrontImage;
//   File? _capturedIdBackImage;
//   String? selectedPhotobas64String;
//   String? selectedSignaturebase64String;
//   String? selectedIdFrontImage;
//   String? selectedIdBackImage;
//   String workflowID = "";
//   String loanOfficer = "";
//
//   /// Images fetched via FCI (Fetch Images) button; used for ID section and Images step.
//   CustomerWFImages? _fetchedImages;
//   bool _fetchingImages = false;
//
//   bool _spouseNameVisible = false;
//
//   bool showButtons = false;
//
//   bool _doingAction = false;
//   bool _rto = false;
//   bool _decline = false;
//
//   List<NextOfKin> choices2 = [];
//   String? selectedValue;
//
//   void setSelectedValue(String? value) {
//     setState(() => selectedValue = value);
//   }
//
//   late Timer _inactivityTimer;
//   void _startInactivityTimer() {
//     _inactivityTimer = Timer(Duration(minutes: 4), () {
//       Navigator.of(context).pushNamedAndRemoveUntil("/login", (route) => false);
//     });
//   }
//
//   void _resetInactivityTimer() {
//     _inactivityTimer.cancel();
//     _startInactivityTimer();
//   }
//
//   var userName;
//   var userRole;
//   Future<void> fetchUser() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       userRole = prefs.getString('user_role')?.toUpperCase() ?? '';
//       userName = prefs.getString('agent_name') ?? '';
//     });
//   }
//
//   Future<String> _getWFId() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String wfIdFromPrefs = prefs.getString("wf_id") ??
//         ''; // Use an empty string as a default value
//     return wfIdFromPrefs;
//   }
//
//   Future<String> _getLo() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String lo = prefs.getString("current_lo") ??
//         ''; // Use an empty string as a default value
//     return lo;
//   }
//
//   /// Fetches ID and document images via FCI endpoint; updates _fetchedImages for display.
//   Future<void> _fetchImages() async {
//     if (workflowID.isEmpty || _fetchingImages) return;
//     setState(() => _fetchingImages = true);
//     try {
//       final images = await fetchApprovalListItemImages(workflowID);
//       if (mounted) {
//         setState(() {
//           _fetchedImages = images;
//           _fetchingImages = false;
//         });
//         if (images != null && !kIsWeb) {
//           if (images.idImageFront.isNotEmpty) {
//             fileFromBase64String(images.idImageFront, "idfront").then((f) {
//               if (mounted) setState(() => _capturedIdFrontImage = f);
//             });
//           }
//           if (images.idImageBack.isNotEmpty) {
//             fileFromBase64String(images.idImageBack, "idback").then((f) {
//               if (mounted) setState(() => _capturedIdBackImage = f);
//             });
//           }
//           if (images.photo.isNotEmpty) {
//             fileFromBase64String(images.photo, "photo").then((f) {
//               if (mounted) setState(() => _capturedPhotoImage = f);
//             });
//           }
//           if (images.signature.isNotEmpty) {
//             fileFromBase64String(images.signature, "signature").then((f) {
//               if (mounted) setState(() => _capturedSignatureImage = f);
//             });
//           }
//         }
//       }
//     } catch (e) {
//       if (mounted) {
//         setState(() => _fetchingImages = false);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Failed to fetch images: $e')),
//         );
//       }
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//     fetchUser().then((value) {
//       print("User $userName $userRole");
//     });
//     _getWFId().then((value) {
//       setState(() {
//         workflowID = value;
//       });
//       fetchApprovalListItem(value).then((value) {
//         // print("Customer workflow data ${value}");
//         setState(() {
//           selectedPDFbase64String = value?.document;
//           // Images are now fetched separately via Fetch Images button (FCI endpoint)
//         });
//         if (!kIsWeb) {
//           pdfFromBase64String(value!.document).then((value) {
//             setState(() {
//               selectedPDF = value;
//             });
//           });
//         }
//         setState(() {
//           currentCustomer = value;
//           choices2 = value?.nextOfKins ?? [];
//           lnameCtrl = TextEditingController(text: currentCustomer?.lastName);
//           tinCtrl = TextEditingController(text: currentCustomer?.taxIDNumber);
//           sNameCtrl = TextEditingController(text: currentCustomer?.spouseName);
//           phoneCtrl = TextEditingController(text: currentCustomer?.mobilePhone);
//           eAddressCtrl =
//               TextEditingController(text: currentCustomer?.emailAddress);
//           cHomeCtrl = TextEditingController(text: currentCustomer?.currentHome);
//           bAddressCtrl =
//               TextEditingController(text: currentCustomer?.businessAddress);
//           bDescriptionCtrl =
//               TextEditingController(text: currentCustomer?.businessDescription);
//           pBoxCtrl = TextEditingController(text: currentCustomer?.poBox);
//           idNoCtrl = TextEditingController(text: currentCustomer?.nationalID);
//           titlesCtrl = TextEditingController(
//               text:
//                   "${splitString(currentCustomer!.title.toUpperCase())} ${currentCustomer!.firstName.toUpperCase()} ${currentCustomer!.middleName.toUpperCase()} ${currentCustomer!.lastName.toUpperCase()}");
//           genderCtrl = TextEditingController(text: currentCustomer?.gender);
//           nationalityCtrl =
//               TextEditingController(text: currentCustomer?.nationality);
//           mStatusCtrl =
//               TextEditingController(text: currentCustomer?.maritalStatus);
//           if (mStatusCtrl == "M~Married") _spouseNameVisible = true;
//           pTypesCtrl =
//               TextEditingController(text: currentCustomer?.propertyType);
//           aTypesCtrl =
//               TextEditingController(text: currentCustomer?.addressType);
//           districtCtrl = TextEditingController(text: currentCustomer?.district);
//           cityCtrl = TextEditingController(text: currentCustomer?.city);
//           stateCtrl = TextEditingController(text: currentCustomer?.state);
//           countryCtrl = TextEditingController(text: currentCustomer?.country);
//           idTypesCtrl = TextEditingController(text: currentCustomer?.idType);
//           mCampaignCtrl =
//               TextEditingController(text: currentCustomer?.marketingReason);
//           oReasonCtrl =
//               TextEditingController(text: currentCustomer?.openingReason);
//           iSectorCtrl = TextEditingController(text: currentCustomer?.industry);
//           tGroupCtrl =
//               TextEditingController(text: currentCustomer?.taxExemptType);
//           dTypesCtrl =
//               TextEditingController(text: currentCustomer?.documentType);
//           dob = currentCustomer!.dob;
//           lnProductCtrl =
//               TextEditingController(text: currentCustomer?.microLoanProduct);
//           cctrlCtrl =
//               TextEditingController(text: currentCustomer?.creditControlLimit);
//
//           // if (currentCustomer!.collaterals.isNotEmpty) {
//           //   collateralTypeCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].collateralTypeCode);
//           //   collateralMvalueCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].marketValue);
//           //   collateralFvalueCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].forcedValue);
//           //   collateralLpercentageCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].lendingPercentage);
//           //   collateralReferenceCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].collateralRef);
//           //   collateralAddressCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].addrLine1);
//           //   collateralTownCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].city);
//           //   collateralCountyCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].countryCode);
//           //   collateralDistrictCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].districtCode);
//           //   collateralIdateCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].collateralIssueDate);
//           //   collateralVdateCtrl = TextEditingController(
//           //       text: currentCustomer?.collaterals[0].collateralVerifiedDate);
//           // } else {
//           //   print("Collaterals ${currentCustomer?.collaterals.length}");
//           // }
//
//           fetchingChoices = false;
//         });
//       });
//     });
//
//     _getLo().then((value) {
//       loanOfficer = value;
//     });
//     _startInactivityTimer();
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
//                 "Customer Approval Workflow",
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
//                     "${currentCustomer != null ? currentCustomer?.status : ""}",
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
//             onTap: () {
//               _resetInactivityTimer();
//             },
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
//                   : Padding(
//                       padding: kIsWeb
//                           ? EdgeInsets.symmetric(
//                               horizontal:
//                                   MediaQuery.of(context).size.width * 0.11)
//                           : const EdgeInsets.all(8.0),
//                       child: Stepper(
//                         type: StepperType.vertical,
//                         steps: getSteps(),
//                         currentStep: currentStep,
//                         onStepContinue: () async {
//                           final isLastStep = currentStep == getSteps().length - 1;
//
//                           if (isLastStep) {
//                             print("End");
//                           }
//                         },
//                         onStepTapped: (step) async {
//                           setState(() => currentStep = step);
//                           final isLastStep = currentStep == getSteps().length - 1;
//
//                           if (isLastStep) {
//                             if (currentCustomer!.status != "APPROVED" ||
//                                 currentCustomer!.status != "DECLINED") {
//                               if (userRole.toString().toLowerCase() !=
//                                   "loan officer") {
//                                 setState(() {
//                                   showButtons = true;
//                                 });
//                               }
//                             }
//                             print("Done completed");
//                           } else {
//                             setState(() {
//                               showButtons = false;
//                             });
//                           }
//                         },
//                         onStepCancel: currentStep == 0
//                             ? null
//                             : () => setState(() => currentStep -= 1),
//                         controlsBuilder:
//                             (BuildContext context, ControlsDetails details) {
//                           return showButtons
//                               ? Padding(
//                                   padding:
//                                       const EdgeInsets.only(top: 40, bottom: 20),
//                                   child: Column(
//                                     children: [
//                                       const Padding(
//                                         padding: EdgeInsets.only(left: 8),
//                                         child: Text(
//                                           "Administration ",
//                                           textAlign: TextAlign.start,
//                                           style: TextStyle(
//                                               color: AppTheme.buttonColor,
//                                               fontWeight: FontWeight.w600,
//                                               fontSize: 18),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 10),
//                                       const Row(
//                                         children: [
//                                           Padding(
//                                             padding: EdgeInsets.only(left: 8),
//                                             child: Text(
//                                               "Comment ",
//                                               textAlign: TextAlign.start,
//                                             ),
//                                           ),
//                                           Padding(
//                                             padding: EdgeInsets.only(bottom: 3),
//                                             child: Text(
//                                               "*",
//                                               style: TextStyle(color: Colors.red),
//                                               textAlign: TextAlign.start,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       const SizedBox(height: 4),
//                                       FormBuilderTextField(
//                                         cursorColor: Colors.black,
//                                         name: 'comment',
//                                         controller: commentCtrl,
//                                         decoration: buildInputDecoration(
//                                           context,
//                                           inputLabel: "",
//                                           inputHint: '',
//                                           backgroundColor: const Color.fromRGBO(
//                                               253, 253, 255, 1),
//                                           borderColor: const Color.fromRGBO(
//                                               0, 0, 235, 0.11),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                       Row(
//                                         children: [
//                                           _doingAction
//                                               ? const Expanded(
//                                                   child: Center(
//                                                     child: SizedBox(
//                                                       height: 20,
//                                                       width: 20,
//                                                       child:
//                                                           CircularProgressIndicator(
//                                                         color:
//                                                             AppTheme.primaryColor,
//                                                         strokeWidth: 2.0,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : Expanded(
//                                                   child: ElevatedButton(
//                                                     style:
//                                                         ElevatedButton.styleFrom(
//                                                             backgroundColor:
//                                                                 Colors.green),
//                                                     onPressed:
//                                                         currentCustomer!.action ==
//                                                                 "APPROVE"
//                                                             ? () async {
//                                                                 setState(() {
//                                                                   _doingAction =
//                                                                       true;
//                                                                 });
//                                                                 if (commentCtrl
//                                                                     .value
//                                                                     .text
//                                                                     .isEmpty) {
//                                                                   setState(() {
//                                                                     _doingAction =
//                                                                         false;
//                                                                   });
//                                                                   FocusScope.of(
//                                                                           context)
//                                                                       .unfocus();
//
//                                                                   _showSnackBar(
//                                                                       context,
//                                                                       "Please enter a comment.");
//                                                                   return;
//                                                                 }
//                                                                 String? deviceId;
//
//                                                                 String tranId =
//                                                                     DateTime.now()
//                                                                         .millisecondsSinceEpoch
//                                                                         .toString();
//                                                                 if (kIsWeb) {
//                                                                   deviceId =
//                                                                       "UE1A.230829.030";
//                                                                 } else {
//                                                                   deviceId =
//                                                                       getDeviceIdSync();
//                                                                 }
//                                                                 String?
//                                                                     encryptedId =
//                                                                     EICrypt.encrypt(
//                                                                         deviceId!);
//                                                                 print(
//                                                                     "Encrypted id : $encryptedId");
//                                                                 var client =
//                                                                     http.Client();
//
//                                                                 try {
//                                                                   var response =
//                                                                       await client
//                                                                           .post(
//                                                                               Uri.parse(Constants
//                                                                                   .url),
//                                                                               headers: {
//                                                                                 "Content-Type": "application/json"
//                                                                               },
//                                                                               body:
//                                                                                   jsonEncode({
//                                                                                 Constants.OPERATION: Constants.DO_CUSTOMER_CREATION,
//                                                                                 Constants.TRAN_ID: tranId,
//                                                                                 Constants.DEVICE_ID: encryptedId,
//                                                                                 "ACTION": currentCustomer!.action,
//                                                                                 "LOAN_OFFICER": loanOfficer,
//                                                                                 Constants.USERNAME: userName,
//                                                                                 "WORKFLOW_ID": workflowID,
//                                                                                 "COMMENT": commentCtrl.value.text,
//                                                                                 // "CUSTOMER":
//                                                                                 //     jsonEncode({
//                                                                                 //   Constants.NATIONALITY:
//                                                                                 //       "221~KENYAN",
//                                                                                 //   Constants.MARITAL_STATUS:
//                                                                                 //       currentCustomer?.maritalStatus,
//                                                                                 //   Constants.DISTRICT_SELECTION:
//                                                                                 //       17,
//                                                                                 //   Constants.STATE:
//                                                                                 //       currentCustomer?.state,
//                                                                                 //   Constants.RIGHT_THUMB_TEMPLATE:
//                                                                                 //       "NA",
//                                                                                 //   Constants.SPOUSE_NAME:
//                                                                                 //       currentCustomer?.spouseName,
//                                                                                 //   Constants.LAST_NAME:
//                                                                                 //       currentCustomer?.lastName,
//                                                                                 //   Constants.FIRST_DEPOSIT:
//                                                                                 //       currentCustomer?.firstDeposit,
//                                                                                 //   Constants.FIRST_NAME:
//                                                                                 //       currentCustomer?.firstName,
//                                                                                 //   Constants.DISTRICT:
//                                                                                 //       currentCustomer?.district,
//                                                                                 //   Constants.OPENING_REASON:
//                                                                                 //       currentCustomer?.openingReason,
//                                                                                 //   Constants
//                                                                                 //       .TAX_EXEMPT_TYPE_SELECTION: 2,
//                                                                                 //   Constants.NATIONAL_ID:
//                                                                                 //       currentCustomer?.nationalID,
//                                                                                 //   Constants.EMAIL_ADDRESS:
//                                                                                 //       currentCustomer?.emailAddress,
//                                                                                 //   Constants.COUNTRY:
//                                                                                 //       currentCustomer?.country,
//                                                                                 //   Constants.DOB:
//                                                                                 //       currentCustomer?.dob,
//                                                                                 //   Constants.GENDER:
//                                                                                 //       currentCustomer?.gender,
//                                                                                 //   Constants.MIDDLE_NAME:
//                                                                                 //       currentCustomer?.middleName,
//                                                                                 //   Constants.PROPERTY_TYPE:
//                                                                                 //       currentCustomer?.propertyType,
//                                                                                 //   Constants.INDUSTRY_TYPE_SELECTION:
//                                                                                 //       12,
//                                                                                 //   Constants.CITY_SELECTION:
//                                                                                 //       12,
//                                                                                 //   Constants.ADDRESS_FROM_DATE:
//                                                                                 //       currentCustomer?.addressFromDate,
//                                                                                 //   Constants.ID_IMAGE_FRONT:
//                                                                                 //       currentCustomer?.idImageFront,
//                                                                                 //   Constants.ID_IMAGE_BACK:
//                                                                                 //       currentCustomer?.idImageBack,
//                                                                                 //   Constants.TAX_ID_NUMBER:
//                                                                                 //       currentCustomer?.taxIDNumber,
//                                                                                 //   Constants.PO_BOX:
//                                                                                 //       currentCustomer?.poBox,
//                                                                                 //   Constants
//                                                                                 //       .MARKETING_REASON_SELECTION: 2,
//                                                                                 //   Constants.INDUSTRY:
//                                                                                 //       currentCustomer?.industry,
//                                                                                 //   Constants.NATIONAL_ID_ISSUE_DT:
//                                                                                 //       currentCustomer?.nationalIDIssueDt,
//                                                                                 //   Constants.TAX_EXEMPT_TYPE:
//                                                                                 //       currentCustomer?.taxExemptType,
//                                                                                 //   Constants.LEFT_THUMB_TEMPLATE:
//                                                                                 //       "NA",
//                                                                                 //   Constants.ADDRESS_TYPE:
//                                                                                 //       currentCustomer?.addressType,
//                                                                                 //   Constants.MARKETING_REASON:
//                                                                                 //       currentCustomer?.marketingReason,
//                                                                                 //   Constants.CURRENT_HOME:
//                                                                                 //       currentCustomer?.currentHome,
//                                                                                 //   Constants.MOBILE_PHONE:
//                                                                                 //       currentCustomer?.mobilePhone,
//                                                                                 //   Constants.STATE_SELECTION:
//                                                                                 //       12,
//                                                                                 //   Constants
//                                                                                 //       .OPENING_REASON_SELECTION: 7,
//                                                                                 //   Constants.CITY:
//                                                                                 //       currentCustomer?.city,
//                                                                                 //   Constants.TITLE:
//                                                                                 //       currentCustomer?.title,
//                                                                                 //   Constants
//                                                                                 //       .ADDRESS_TYPE_SELECTION: 1,
//                                                                                 //   Constants
//                                                                                 //       .COUNTRY_SELECTION: 1,
//                                                                                 //   Constants
//                                                                                 //       .PROPERTY_TYPE_SELECTION: 4,
//                                                                                 //   Constants.PHOTO:
//                                                                                 //       currentCustomer?.photo,
//                                                                                 //   Constants.SIGNATURE:
//                                                                                 //       currentCustomer?.signature,
//                                                                                 //   Constants.ID_TYPE:
//                                                                                 //       currentCustomer?.idType,
//                                                                                 //   "DOCUMENT_TYPE":
//                                                                                 //       currentCustomer?.documentType
//                                                                                 // })
//                                                                               }))
//                                                                           .timeout(
//                                                                               const Duration(seconds: 155),
//                                                                               onTimeout:
//                                                                                   () {
//                                                                     print(
//                                                                         "timeout");
//                                                                     setState(() {
//                                                                       _doingAction =
//                                                                           false;
//                                                                     });
//                                                                     showDialog(
//                                                                       context: this
//                                                                           .context,
//                                                                       barrierDismissible:
//                                                                           false,
//                                                                       builder:
//                                                                           (context) =>
//                                                                               AlertDialog(
//                                                                         elevation:
//                                                                             6,
//                                                                         title:
//                                                                             const Text(
//                                                                           'Connection Error',
//                                                                           textAlign:
//                                                                               TextAlign.center,
//                                                                         ),
//                                                                         contentPadding: const EdgeInsets
//                                                                             .symmetric(
//                                                                             horizontal:
//                                                                                 45,
//                                                                             vertical:
//                                                                                 20),
//                                                                         content:
//                                                                             Container(
//                                                                           child: const Text(
//                                                                               "Please check your internet and retry"),
//                                                                         ),
//                                                                         actions: <Widget>[
//                                                                           Padding(
//                                                                             padding: const EdgeInsets
//                                                                                 .only(
//                                                                                 top: 15.0,
//                                                                                 bottom: 30,
//                                                                                 right: 30,
//                                                                                 left: 30),
//                                                                             child: CustomFlatButton(
//                                                                                 onPressed: () {
//                                                                                   Navigator.of(context).pop();
//                                                                                 },
//                                                                                 color: AppTheme.buttonColor,
//                                                                                 text: "Retry"),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     );
//                                                                     throw Exception(
//                                                                         "Internet error");
//                                                                   });
//
//                                                                   // print("Response ${response.body}");
//                                                                   print(
//                                                                       "Request: \n Workflow ID $workflowID\n Action ${currentCustomer!.action}");
//                                                                   if (response
//                                                                           .statusCode !=
//                                                                       200) {
//                                                                     //return false;
//                                                                     print(response
//                                                                         .body
//                                                                         .toString());
//                                                                     //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                                     setState(() {
//                                                                       _doingAction =
//                                                                           false;
//                                                                     });
//                                                                     showDialog(
//                                                                       context: this
//                                                                           .context,
//                                                                       barrierDismissible:
//                                                                           false,
//                                                                       builder:
//                                                                           (context) =>
//                                                                               AlertDialog(
//                                                                         elevation:
//                                                                             6,
//                                                                         title:
//                                                                             const Text(
//                                                                           'Error',
//                                                                           textAlign:
//                                                                               TextAlign.center,
//                                                                         ),
//                                                                         contentPadding: const EdgeInsets
//                                                                             .symmetric(
//                                                                             horizontal:
//                                                                                 45,
//                                                                             vertical:
//                                                                                 20),
//                                                                         content:
//                                                                             Container(
//                                                                           child: const Text(
//                                                                               "Error performing action. Please retry."),
//                                                                         ),
//                                                                         actions: <Widget>[
//                                                                           Padding(
//                                                                             padding: const EdgeInsets
//                                                                                 .only(
//                                                                                 top: 15.0,
//                                                                                 bottom: 30,
//                                                                                 right: 30,
//                                                                                 left: 30),
//                                                                             child: CustomFlatButton(
//                                                                                 onPressed: () {
//                                                                                   Navigator.of(context).pop();
//                                                                                 },
//                                                                                 color: AppTheme.buttonColor,
//                                                                                 text: "Retry"),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     );
//                                                                   } else {
//                                                                     var decodedResponse =
//                                                                         jsonDecode(
//                                                                                 utf8.decode(response.bodyBytes))
//                                                                             as Map;
//                                                                     var responseCode =
//                                                                         decodedResponse[
//                                                                                 'RESPONSE_CODE']
//                                                                             as String;
//                                                                     //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                                     print(
//                                                                         "Response code : $responseCode");
//
//                                                                     setState(() {
//                                                                       _doingAction =
//                                                                           false;
//                                                                     });
//                                                                     if (responseCode ==
//                                                                         Constants
//                                                                             .XAPI_APPROVED) {
//                                                                       showDialog(
//                                                                         context: this
//                                                                             .context,
//                                                                         barrierDismissible:
//                                                                             false,
//                                                                         builder:
//                                                                             (context) =>
//                                                                                 PopScope(
//                                                                                   canPop: false,
//                                                                                   child: AlertDialog(
//                                                                                                                                                             elevation:
//                                                                                                                                                                 6,
//                                                                                                                                                             title:
//                                                                                                                                                                 const Text(
//                                                                                                                                                               'Success',
//                                                                                                                                                               textAlign:
//                                                                                   TextAlign.center,
//                                                                                                                                                             ),
//                                                                                                                                                             contentPadding: const EdgeInsets
//                                                                                                                                                                 .symmetric(
//                                                                                                                                                                 horizontal:
//                                                                                     45,
//                                                                                                                                                                 vertical:
//                                                                                     20),
//                                                                                                                                                             actions: <Widget>[
//                                                                                                                                                               Padding(
//                                                                                                                                                                 padding: const EdgeInsets.only(
//                                                                                     top: 15.0,
//                                                                                     bottom: 30,
//                                                                                     right: 30,
//                                                                                     left: 30),
//                                                                                                                                                                 child: CustomFlatButton(
//                                                                                     onPressed: () {
//                                                                                       Navigator.of(context).pushNamed("/list/approve/customer");
//                                                                                     },
//                                                                                     color: AppTheme.buttonColor,
//                                                                                     text: "Continue"),
//                                                                                                                                                               )
//                                                                                                                                                             ],
//                                                                                                                                                           ),
//                                                                                 ),
//                                                                       );
//                                                                     } else {
//                                                                       showDialog(
//                                                                         context:
//                                                                             context,
//                                                                         barrierDismissible:
//                                                                             false,
//                                                                         builder:
//                                                                             (context) =>
//                                                                                 AlertDialog(
//                                                                           elevation:
//                                                                               6,
//                                                                           title:
//                                                                               const Text(
//                                                                             'Error',
//                                                                             textAlign:
//                                                                                 TextAlign.center,
//                                                                           ),
//                                                                           contentPadding: const EdgeInsets
//                                                                               .symmetric(
//                                                                               horizontal:
//                                                                                   45,
//                                                                               vertical:
//                                                                                   20),
//                                                                           content:
//                                                                               SizedBox(
//                                                                             width:
//                                                                                 MediaQuery.of(context).size.width * .6,
//                                                                             child:
//                                                                                 Column(
//                                                                               mainAxisAlignment:
//                                                                                   MainAxisAlignment.center,
//                                                                               mainAxisSize:
//                                                                                   MainAxisSize.min,
//                                                                               children: [
//                                                                                 Text(
//                                                                                   decodedResponse['RESPONSE_MSG'] as String,
//                                                                                 ),
//                                                                                 const SizedBox(
//                                                                                   height: 10,
//                                                                                 ),
//                                                                               ],
//                                                                             ),
//                                                                           ),
//                                                                           actions: <Widget>[
//                                                                             Padding(
//                                                                               padding: const EdgeInsets.only(
//                                                                                   top: 15.0,
//                                                                                   bottom: 30,
//                                                                                   right: 30,
//                                                                                   left: 30),
//                                                                               child: CustomFlatButton(
//                                                                                   onPressed: () => {
//                                                                                         Navigator.of(context).pop()
//                                                                                       },
//                                                                                   color: AppTheme.buttonColor,
//                                                                                   text: "Retry"),
//                                                                             )
//                                                                           ],
//                                                                         ),
//                                                                       );
//                                                                     }
//                                                                   }
//
//                                                                   print(response
//                                                                       .body
//                                                                       .toString());
//                                                                   //return false;
//                                                                 } on Exception catch (_, exce) {
//                                                                   throw Exception(
//                                                                       exce);
//                                                                 } finally {
//                                                                   client.close();
//                                                                 }
//                                                               }
//                                                             : () async {
//                                                                 setState(() {
//                                                                   _doingAction =
//                                                                       true;
//                                                                 });
//                                                                 if (commentCtrl
//                                                                     .value
//                                                                     .text
//                                                                     .isEmpty) {
//                                                                   setState(() {
//                                                                     _doingAction =
//                                                                         false;
//                                                                   });
//                                                                   FocusScope.of(
//                                                                           context)
//                                                                       .unfocus();
//
//                                                                   _showSnackBar(
//                                                                       context,
//                                                                       "Please enter a comment.");
//                                                                   return;
//                                                                 }
//                                                                 String? deviceId;
//
//                                                                 String tranId =
//                                                                     DateTime.now()
//                                                                         .millisecondsSinceEpoch
//                                                                         .toString();
//                                                                 if (kIsWeb) {
//                                                                   deviceId =
//                                                                       "UE1A.230829.030";
//                                                                 } else {
//                                                                   deviceId =
//                                                                       getDeviceIdSync();
//                                                                 }
//
//                                                                 String?
//                                                                     encryptedId =
//                                                                     EICrypt.encrypt(
//                                                                         deviceId!);
//                                                                 print(
//                                                                     "Encrypted id : $encryptedId");
//                                                                 var client =
//                                                                     http.Client();
//
//                                                                 try {
//                                                                   var response =
//                                                                       await client
//                                                                           .post(
//                                                                               Uri.parse(Constants
//                                                                                   .url),
//                                                                               headers: {
//                                                                                 "Content-Type": "application/json"
//                                                                               },
//                                                                               body:
//                                                                                   jsonEncode({
//                                                                                 Constants.OPERATION: "DAW",
//                                                                                 Constants.TRAN_ID: tranId,
//                                                                                 Constants.DEVICE_ID: encryptedId,
//                                                                                 "ACTION": currentCustomer!.action,
//                                                                                 Constants.USERNAME: userName,
//                                                                                 "WORKFLOW_ID": workflowID,
//                                                                                 "COMMENT": commentCtrl.value.text,
//                                                                               }))
//                                                                           .timeout(
//                                                                               const Duration(seconds: 155),
//                                                                               onTimeout:
//                                                                                   () {
//                                                                     print(
//                                                                         "timeout");
//                                                                     setState(() {
//                                                                       _doingAction =
//                                                                           false;
//                                                                     });
//                                                                     showDialog(
//                                                                       context: this
//                                                                           .context,
//                                                                       barrierDismissible:
//                                                                           false,
//                                                                       builder:
//                                                                           (context) =>
//                                                                               AlertDialog(
//                                                                         elevation:
//                                                                             6,
//                                                                         title:
//                                                                             const Text(
//                                                                           'Connection Error',
//                                                                           textAlign:
//                                                                               TextAlign.center,
//                                                                         ),
//                                                                         contentPadding: const EdgeInsets
//                                                                             .symmetric(
//                                                                             horizontal:
//                                                                                 45,
//                                                                             vertical:
//                                                                                 20),
//                                                                         content:
//                                                                             Container(
//                                                                           child: const Text(
//                                                                               "Please check your internet and retry"),
//                                                                         ),
//                                                                         actions: <Widget>[
//                                                                           Padding(
//                                                                             padding: const EdgeInsets
//                                                                                 .only(
//                                                                                 top: 15.0,
//                                                                                 bottom: 30,
//                                                                                 right: 30,
//                                                                                 left: 30),
//                                                                             child: CustomFlatButton(
//                                                                                 onPressed: () {
//                                                                                   Navigator.of(context).pop();
//                                                                                 },
//                                                                                 color: AppTheme.buttonColor,
//                                                                                 text: "Retry"),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     );
//                                                                     throw Exception(
//                                                                         "Internet error");
//                                                                   });
//
//                                                                   // print("Response ${response.body}");
//                                                                   print(
//                                                                       "Request: \n Workflow ID $workflowID\n Action ${currentCustomer!.action}");
//                                                                   if (response
//                                                                           .statusCode !=
//                                                                       200) {
//                                                                     //return false;
//                                                                     print(response
//                                                                         .body
//                                                                         .toString());
//                                                                     //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                                     setState(() {
//                                                                       _doingAction =
//                                                                           false;
//                                                                     });
//                                                                     showDialog(
//                                                                       context: this
//                                                                           .context,
//                                                                       barrierDismissible:
//                                                                           false,
//                                                                       builder:
//                                                                           (context) =>
//                                                                               AlertDialog(
//                                                                         elevation:
//                                                                             6,
//                                                                         title:
//                                                                             const Text(
//                                                                           'Error',
//                                                                           textAlign:
//                                                                               TextAlign.center,
//                                                                         ),
//                                                                         contentPadding: const EdgeInsets
//                                                                             .symmetric(
//                                                                             horizontal:
//                                                                                 45,
//                                                                             vertical:
//                                                                                 20),
//                                                                         content:
//                                                                             Container(
//                                                                           child: const Text(
//                                                                               "Error performing action. Please retry."),
//                                                                         ),
//                                                                         actions: <Widget>[
//                                                                           Padding(
//                                                                             padding: const EdgeInsets
//                                                                                 .only(
//                                                                                 top: 15.0,
//                                                                                 bottom: 30,
//                                                                                 right: 30,
//                                                                                 left: 30),
//                                                                             child: CustomFlatButton(
//                                                                                 onPressed: () {
//                                                                                   Navigator.of(context).pop();
//                                                                                 },
//                                                                                 color: AppTheme.buttonColor,
//                                                                                 text: "Retry"),
//                                                                           )
//                                                                         ],
//                                                                       ),
//                                                                     );
//                                                                   } else {
//                                                                     var decodedResponse =
//                                                                         jsonDecode(
//                                                                                 utf8.decode(response.bodyBytes))
//                                                                             as Map;
//                                                                     var responseCode =
//                                                                         decodedResponse[
//                                                                                 'RESPONSE_CODE']
//                                                                             as String;
//                                                                     //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                                     print(
//                                                                         "Response code : $responseCode");
//
//                                                                     setState(() {
//                                                                       _doingAction =
//                                                                           false;
//                                                                     });
//                                                                     if (responseCode ==
//                                                                         Constants
//                                                                             .XAPI_APPROVED) {
//                                                                       showDialog(
//                                                                         context: this
//                                                                             .context,
//                                                                         barrierDismissible:
//                                                                             false,
//                                                                         builder:
//                                                                             (context) =>
//                                                                                 PopScope(
//                                                                                   canPop: false,
//                                                                                   child: AlertDialog(
//                                                                                                                                                             elevation:
//                                                                                                                                                                 6,
//                                                                                                                                                             title:
//                                                                                                                                                                 const Text(
//                                                                                                                                                               'Success',
//                                                                                                                                                               textAlign:
//                                                                                   TextAlign.center,
//                                                                                                                                                             ),
//                                                                                                                                                             contentPadding: const EdgeInsets
//                                                                                                                                                                 .symmetric(
//                                                                                                                                                                 horizontal:
//                                                                                     45,
//                                                                                                                                                                 vertical:
//                                                                                     20),
//                                                                                                                                                             actions: <Widget>[
//                                                                                                                                                               Padding(
//                                                                                                                                                                 padding: const EdgeInsets.only(
//                                                                                     top: 15.0,
//                                                                                     bottom: 30,
//                                                                                     right: 30,
//                                                                                     left: 30),
//                                                                                                                                                                 child: CustomFlatButton(
//                                                                                     onPressed: () {
//                                                                                       Navigator.of(context).pushNamed("/list/approve/customer");
//                                                                                     },
//                                                                                     color: AppTheme.buttonColor,
//                                                                                     text: "Continue"),
//                                                                                                                                                               )
//                                                                                                                                                             ],
//                                                                                                                                                           ),
//                                                                                 ),
//                                                                       );
//                                                                     } else {
//                                                                       showDialog(
//                                                                         context:
//                                                                             context,
//                                                                         barrierDismissible:
//                                                                             false,
//                                                                         builder:
//                                                                             (context) =>
//                                                                                 PopScope(
//                                                                                   canPop: false,
//                                                                                   child: AlertDialog(
//                                                                                                                                                             elevation:
//                                                                                                                                                                 6,
//                                                                                                                                                             title:
//                                                                                                                                                                 const Text(
//                                                                                                                                                               'Error',
//                                                                                                                                                               textAlign:
//                                                                                   TextAlign.center,
//                                                                                                                                                             ),
//                                                                                                                                                             contentPadding: const EdgeInsets
//                                                                                                                                                                 .symmetric(
//                                                                                                                                                                 horizontal:
//                                                                                     45,
//                                                                                                                                                                 vertical:
//                                                                                     20),
//                                                                                                                                                             content:
//                                                                                                                                                                 SizedBox(
//                                                                                                                                                               width:
//                                                                                   MediaQuery.of(context).size.width * .6,
//                                                                                                                                                               child:
//                                                                                   Column(
//                                                                                                                                                                 mainAxisAlignment:
//                                                                                     MainAxisAlignment.center,
//                                                                                                                                                                 mainAxisSize:
//                                                                                     MainAxisSize.min,
//                                                                                                                                                                 children: [
//                                                                                   Text(
//                                                                                     decodedResponse['RESPONSE_MSG'] as String,
//                                                                                   ),
//                                                                                   const SizedBox(
//                                                                                     height: 10,
//                                                                                   ),
//                                                                                                                                                                 ],
//                                                                                                                                                               ),
//                                                                                                                                                             ),
//                                                                                                                                                             actions: <Widget>[
//                                                                                                                                                               Padding(
//                                                                                                                                                                 padding: const EdgeInsets.only(
//                                                                                     top: 15.0,
//                                                                                     bottom: 30,
//                                                                                     right: 30,
//                                                                                     left: 30),
//                                                                                                                                                                 child: CustomFlatButton(
//                                                                                     onPressed: () => {
//                                                                                           Navigator.of(context).pop()
//                                                                                         },
//                                                                                     color: AppTheme.buttonColor,
//                                                                                     text: "Retry"),
//                                                                                                                                                               )
//                                                                                                                                                             ],
//                                                                                                                                                           ),
//                                                                                 ),
//                                                                       );
//                                                                     }
//                                                                   }
//
//                                                                   print(response
//                                                                       .body
//                                                                       .toString());
//                                                                   //return false;
//                                                                 } on Exception catch (_, exce) {
//                                                                   throw Exception(
//                                                                       exce);
//                                                                 } finally {
//                                                                   client.close();
//                                                                 }
//                                                               },
//                                                     child: Text(
//                                                         currentCustomer!.action),
//                                                   ),
//                                                 ),
//                                           const SizedBox(
//                                             width: 10,
//                                           ),
//                                           _rto
//                                               ? const Expanded(
//                                                   child: Center(
//                                                     child: SizedBox(
//                                                       height: 20,
//                                                       width: 20,
//                                                       child:
//                                                           CircularProgressIndicator(
//                                                         color:
//                                                             AppTheme.primaryColor,
//                                                         strokeWidth: 2.0,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : Expanded(
//                                                   child: ElevatedButton(
//                                                     onPressed: () async {
//                                                       setState(() {
//                                                         _rto = true;
//                                                       });
//
//                                                       if (commentCtrl
//                                                           .value.text.isEmpty) {
//                                                         setState(() {
//                                                           _rto = false;
//                                                         });
//                                                         FocusScope.of(context)
//                                                             .unfocus();
//
//                                                         _showSnackBar(context,
//                                                             "Please enter a comment.");
//                                                         return;
//                                                       }
//
//                                                       showDialog(
//                                                         context: context,
//                                                         barrierDismissible: false,
//                                                         builder: (context) =>
//                                                             PopScope(
//                                                               canPop: false,
//                                                               child: AlertDialog(
//                                                                                                                         title: const Text(
//                                                               'Return To Originator',
//                                                               textAlign:
//                                                                   TextAlign.center,
//                                                                                                                         ),
//                                                                                                                         contentPadding:
//                                                                 const EdgeInsets
//                                                                     .symmetric(
//                                                                     horizontal: 45,
//                                                                     vertical: 20),
//                                                                                                                         content: SizedBox(
//                                                               width: MediaQuery.of(
//                                                                           context)
//                                                                       .size
//                                                                       .width *
//                                                                   .55,
//                                                               child: Text(
//                                                                   "Are you sure?"),
//                                                                                                                         ),
//                                                                                                                         actions: <Widget>[
//                                                               Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .all(20.0),
//                                                                 child: Row(
//                                                                   mainAxisAlignment:
//                                                                       MainAxisAlignment
//                                                                           .end,
//                                                                   children: [
//                                                                     SizedBox(
//                                                                       width: 150,
//                                                                       child: CustomFlatButton(
//                                                                           onPressed: () async {
//                                                                             String?
//                                                                                 deviceId;
//
//                                                                             String tranId = DateTime.now()
//                                                                                 .millisecondsSinceEpoch
//                                                                                 .toString();
//                                                                             if (kIsWeb) {
//                                                                               deviceId =
//                                                                                   "UE1A.230829.030";
//                                                                             } else {
//                                                                               deviceId =
//                                                                                   getDeviceIdSync();
//                                                                             }
//                                                                             String?
//                                                                                 encryptedId =
//                                                                                 EICrypt.encrypt(deviceId!);
//                                                                             print(
//                                                                                 "Encrypted id : $encryptedId");
//                                                                             print(
//                                                                                 "About to send it back for RTO.");
//                                                                             var client =
//                                                                                 http.Client();
//
//                                                                             try {
//                                                                               var response = await client
//                                                                                   .post(Uri.parse(Constants.url),
//                                                                                       headers: {"Content-Type": "application/json"},
//                                                                                       body: jsonEncode({
//                                                                                         Constants.OPERATION: "DAW",
//                                                                                         Constants.TRAN_ID: tranId,
//                                                                                         Constants.DEVICE_ID: encryptedId,
//                                                                                         "ACTION": "RTO",
//                                                                                         Constants.USERNAME: userName,
//                                                                                         "WORKFLOW_ID": workflowID,
//                                                                                       }))
//                                                                                   .timeout(const Duration(seconds: 155), onTimeout: () {
//                                                                                 print("timeout");
//                                                                                 setState(() {
//                                                                                   _rto = false;
//                                                                                 });
//                                                                                 showDialog(
//                                                                                   context: this.context,
//                                                                                   barrierDismissible: false,
//                                                                                   builder: (context) => AlertDialog(
//                                                                                     elevation: 6,
//                                                                                     title: const Text(
//                                                                                       'Connection Error',
//                                                                                       textAlign: TextAlign.center,
//                                                                                     ),
//                                                                                     contentPadding: const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                                                                                     content: Container(
//                                                                                       child: const Text("Please check your internet and retry"),
//                                                                                     ),
//                                                                                     actions: <Widget>[
//                                                                                       Padding(
//                                                                                         padding: const EdgeInsets.only(top: 15.0, bottom: 30, right: 30, left: 30),
//                                                                                         child: CustomFlatButton(
//                                                                                             onPressed: () {
//                                                                                               Navigator.of(context).pop();
//                                                                                             },
//                                                                                             color: AppTheme.buttonColor,
//                                                                                             text: "Retry"),
//                                                                                       )
//                                                                                     ],
//                                                                                   ),
//                                                                                 );
//                                                                                 throw Exception("Internet error");
//                                                                               });
//
//                                                                               // print("Response ${response.body}");
//                                                                               print(
//                                                                                   "Request: \n Workflow ID $workflowID\n Action ${currentCustomer!.action}");
//                                                                               if (response.statusCode !=
//                                                                                   200) {
//                                                                                 //return false;
//                                                                                 print(response.body.toString());
//                                                                                 //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                                                 setState(() {
//                                                                                   _rto = false;
//                                                                                 });
//                                                                                 showDialog(
//                                                                                   context: this.context,
//                                                                                   barrierDismissible: false,
//                                                                                   builder: (context) => AlertDialog(
//                                                                                     elevation: 6,
//                                                                                     title: const Text(
//                                                                                       'Error',
//                                                                                       textAlign: TextAlign.center,
//                                                                                     ),
//                                                                                     contentPadding: const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                                                                                     content: Container(
//                                                                                       child: const Text("Error performing action. Please retry."),
//                                                                                     ),
//                                                                                     actions: <Widget>[
//                                                                                       Padding(
//                                                                                         padding: const EdgeInsets.only(top: 15.0, bottom: 30, right: 30, left: 30),
//                                                                                         child: CustomFlatButton(
//                                                                                             onPressed: () {
//                                                                                               Navigator.of(context).pop();
//                                                                                             },
//                                                                                             color: AppTheme.buttonColor,
//                                                                                             text: "Retry"),
//                                                                                       )
//                                                                                     ],
//                                                                                   ),
//                                                                                 );
//                                                                               } else {
//                                                                                 var decodedResponse =
//                                                                                     jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//                                                                                 var responseCode =
//                                                                                     decodedResponse['RESPONSE_CODE'] as String;
//                                                                                 //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                                                 print("Response code : $responseCode");
//
//                                                                                 setState(() {
//                                                                                   _rto = false;
//                                                                                 });
//                                                                                 if (responseCode ==
//                                                                                     Constants.XAPI_APPROVED) {
//                                                                                   showDialog(
//                                                                                     context: this.context,
//                                                                                     barrierDismissible: false,
//                                                                                     builder: (context) => PopScope(
//                                                                                       canPop: false,
//                                                                                       child: AlertDialog(
//                                                                                         elevation: 6,
//                                                                                         title: const Text(
//                                                                                           'Success',
//                                                                                           textAlign: TextAlign.center,
//                                                                                         ),
//                                                                                         contentPadding: const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                                                                                         actions: <Widget>[
//                                                                                           Padding(
//                                                                                             padding: const EdgeInsets.only(top: 15.0, bottom: 30, right: 30, left: 30),
//                                                                                             child: CustomFlatButton(
//                                                                                                 onPressed: () {
//                                                                                                   Navigator.of(context).pushNamed("/list/approve/customer");
//                                                                                                 },
//                                                                                                 color: AppTheme.buttonColor,
//                                                                                                 text: "Continue"),
//                                                                                           )
//                                                                                         ],
//                                                                                       ),
//                                                                                     ),
//                                                                                   );
//                                                                                 } else {
//                                                                                   showDialog(
//                                                                                     context: context,
//                                                                                     barrierDismissible: false,
//                                                                                     builder: (context) => AlertDialog(
//                                                                                       elevation: 6,
//                                                                                       title: const Text(
//                                                                                         'Error',
//                                                                                         textAlign: TextAlign.center,
//                                                                                       ),
//                                                                                       contentPadding: const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                                                                                       content: SizedBox(
//                                                                                         width: MediaQuery.of(context).size.width * .6,
//                                                                                         child: Column(
//                                                                                           mainAxisAlignment: MainAxisAlignment.center,
//                                                                                           mainAxisSize: MainAxisSize.min,
//                                                                                           children: [
//                                                                                             Text(
//                                                                                               decodedResponse['RESPONSE_MSG'] as String,
//                                                                                             ),
//                                                                                             const SizedBox(
//                                                                                               height: 10,
//                                                                                             ),
//                                                                                           ],
//                                                                                         ),
//                                                                                       ),
//                                                                                       actions: <Widget>[
//                                                                                         Padding(
//                                                                                           padding: const EdgeInsets.only(top: 15.0, bottom: 30, right: 30, left: 30),
//                                                                                           child: CustomFlatButton(onPressed: () => {Navigator.of(context).pop()}, color: AppTheme.buttonColor, text: "Retry"),
//                                                                                         )
//                                                                                       ],
//                                                                                     ),
//                                                                                   );
//                                                                                 }
//                                                                               }
//
//                                                                               print(response
//                                                                                   .body
//                                                                                   .toString());
//                                                                               //return false;
//                                                                             } on Exception catch (_, exce) {
//                                                                               throw Exception(
//                                                                                   exce);
//                                                                             } finally {
//                                                                               client
//                                                                                   .close();
//                                                                             }
//                                                                           },
//                                                                           color: Colors.green,
//                                                                           text: "Yes"),
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: 20,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: 150,
//                                                                       child: CustomFlatButton(
//                                                                           onPressed: () {
//                                                                             Navigator.of(context)
//                                                                                 .pop();
//
//                                                                             setState(
//                                                                                 () {
//                                                                               _rto =
//                                                                                   false;
//                                                                             });
//                                                                           },
//                                                                           color: Colors.red,
//                                                                           text: "No"),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                                                                                         ],
//                                                                                                                       ),
//                                                             ),
//                                                       );
//                                                     },
//                                                     child: const Text("RTO"),
//                                                   ),
//                                                 ),
//                                           const SizedBox(
//                                             width: 10,
//                                           ),
//                                           _decline
//                                               ? const Expanded(
//                                                   child: Center(
//                                                     child: SizedBox(
//                                                       height: 20,
//                                                       width: 20,
//                                                       child:
//                                                           CircularProgressIndicator(
//                                                         color:
//                                                             AppTheme.primaryColor,
//                                                         strokeWidth: 2.0,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 )
//                                               : Expanded(
//                                                   child: ElevatedButton(
//                                                     style:
//                                                         ElevatedButton.styleFrom(
//                                                             backgroundColor:
//                                                                 Colors.red),
//                                                     onPressed: () async {
//                                                       setState(() {
//                                                         _decline = true;
//                                                       });
//                                                       if (commentCtrl
//                                                           .value.text.isEmpty) {
//                                                         setState(() {
//                                                           _decline = false;
//                                                         });
//                                                         FocusScope.of(context)
//                                                             .unfocus();
//
//                                                         _showSnackBar(context,
//                                                             "Please enter a comment.");
//                                                         return;
//                                                       }
//                                                       String? deviceId;
//
//                                                       String tranId = DateTime
//                                                               .now()
//                                                           .millisecondsSinceEpoch
//                                                           .toString();
//                                                       if (kIsWeb) {
//                                                         deviceId =
//                                                             "UE1A.230829.030";
//                                                       } else {
//                                                         deviceId =
//                                                             getDeviceIdSync();
//                                                       }
//                                                       String? encryptedId =
//                                                           EICrypt.encrypt(
//                                                               deviceId!);
//                                                       print(
//                                                           "Encrypted id : $encryptedId");
//                                                       var client = http.Client();
//
//                                                       try {
//                                                         var response =
//                                                             await client
//                                                                 .post(
//                                                                     Uri.parse(
//                                                                         Constants
//                                                                             .url),
//                                                                     headers: {
//                                                                       "Content-Type":
//                                                                           "application/json"
//                                                                     },
//                                                                     body:
//                                                                         jsonEncode({
//                                                                       Constants
//                                                                               .OPERATION:
//                                                                           "DAW",
//                                                                       Constants
//                                                                               .TRAN_ID:
//                                                                           tranId,
//                                                                       Constants
//                                                                               .DEVICE_ID:
//                                                                           encryptedId,
//                                                                       "ACTION":
//                                                                           "DECLINE",
//                                                                       Constants
//                                                                               .USERNAME:
//                                                                           userName,
//                                                                       "WORKFLOW_ID":
//                                                                           workflowID,
//                                                                     }))
//                                                                 .timeout(
//                                                                     const Duration(
//                                                                         seconds:
//                                                                             155),
//                                                                     onTimeout:
//                                                                         () {
//                                                           print("timeout");
//                                                           setState(() {
//                                                             _decline = false;
//                                                           });
//                                                           showDialog(
//                                                             context: this.context,
//                                                             barrierDismissible:
//                                                                 false,
//                                                             builder: (context) =>
//                                                                 AlertDialog(
//                                                               elevation: 6,
//                                                               title: const Text(
//                                                                 'Connection Error',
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
//                                                               content: Container(
//                                                                 child: const Text(
//                                                                     "Please check your internet and retry"),
//                                                               ),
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
//                                                                                 .pop();
//                                                                           },
//                                                                           color: AppTheme
//                                                                               .buttonColor,
//                                                                           text:
//                                                                               "Retry"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                           throw Exception(
//                                                               "Internet error");
//                                                         });
//
//                                                         // print("Response ${response.body}");
//                                                         print(
//                                                             "Request: \n Workflow ID $workflowID\n Action ${currentCustomer!.action}");
//                                                         if (response.statusCode !=
//                                                             200) {
//                                                           //return false;
//                                                           print(response.body
//                                                               .toString());
//                                                           //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//
//                                                           setState(() {
//                                                             _decline = false;
//                                                           });
//                                                           showDialog(
//                                                             context: this.context,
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
//                                                               content: Container(
//                                                                 child: const Text(
//                                                                     "Error performing action. Please retry."),
//                                                               ),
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
//                                                                                 .pop();
//                                                                           },
//                                                                           color: AppTheme
//                                                                               .buttonColor,
//                                                                           text:
//                                                                               "Retry"),
//                                                                 )
//                                                               ],
//                                                             ),
//                                                           );
//                                                         } else {
//                                                           var decodedResponse =
//                                                               jsonDecode(utf8.decode(
//                                                                       response
//                                                                           .bodyBytes))
//                                                                   as Map;
//                                                           var responseCode =
//                                                               decodedResponse[
//                                                                       'RESPONSE_CODE']
//                                                                   as String;
//                                                           //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//
//                                                           print(
//                                                               "Response code : $responseCode");
//
//                                                           setState(() {
//                                                             _decline = false;
//                                                           });
//                                                           if (responseCode ==
//                                                               Constants
//                                                                   .XAPI_APPROVED) {
//                                                             showDialog(
//                                                               context:
//                                                                   this.context,
//                                                               barrierDismissible:
//                                                                   false,
//                                                               builder:
//                                                                   (context) =>
//                                                                       PopScope(
//                                                                         canPop: false,
//                                                                         child: AlertDialog(
//                                                                                                                                         elevation: 6,
//                                                                                                                                         title: const Text(
//                                                                                                                                           'Success',
//                                                                                                                                           textAlign:
//                                                                         TextAlign
//                                                                             .center,
//                                                                                                                                         ),
//                                                                                                                                         contentPadding:
//                                                                                                                                             const EdgeInsets
//                                                                           .symmetric(
//                                                                           horizontal:
//                                                                               45,
//                                                                           vertical:
//                                                                               20),
//                                                                                                                                         actions: <Widget>[
//                                                                                                                                           Padding(
//                                                                                                                                             padding: const EdgeInsets
//                                                                           .only(
//                                                                           top: 15.0,
//                                                                           bottom:
//                                                                               30,
//                                                                           right: 30,
//                                                                           left: 30),
//                                                                                                                                             child: CustomFlatButton(
//                                                                           onPressed: () {
//                                                                             Navigator.of(context)
//                                                                                 .pushNamed("/list/approve/customer");
//                                                                           },
//                                                                           color: AppTheme.buttonColor,
//                                                                           text: "Continue"),
//                                                                                                                                           )
//                                                                                                                                         ],
//                                                                                                                                       ),
//                                                                       ),
//                                                             );
//                                                           } else {
//                                                             showDialog(
//                                                               context: context,
//                                                               barrierDismissible:
//                                                                   false,
//                                                               builder:
//                                                                   (context) =>
//                                                                       AlertDialog(
//                                                                 elevation: 6,
//                                                                 title: const Text(
//                                                                   'Error',
//                                                                   textAlign:
//                                                                       TextAlign
//                                                                           .center,
//                                                                 ),
//                                                                 contentPadding:
//                                                                     const EdgeInsets
//                                                                         .symmetric(
//                                                                         horizontal:
//                                                                             45,
//                                                                         vertical:
//                                                                             20),
//                                                                 content: SizedBox(
//                                                                   width: MediaQuery.of(
//                                                                               context)
//                                                                           .size
//                                                                           .width *
//                                                                       .6,
//                                                                   child: Column(
//                                                                     mainAxisAlignment:
//                                                                         MainAxisAlignment
//                                                                             .center,
//                                                                     mainAxisSize:
//                                                                         MainAxisSize
//                                                                             .min,
//                                                                     children: [
//                                                                       Text(
//                                                                         decodedResponse[
//                                                                                 'RESPONSE_MSG']
//                                                                             as String,
//                                                                       ),
//                                                                       const SizedBox(
//                                                                         height:
//                                                                             10,
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                                 actions: <Widget>[
//                                                                   Padding(
//                                                                     padding: const EdgeInsets
//                                                                         .only(
//                                                                         top: 15.0,
//                                                                         bottom:
//                                                                             30,
//                                                                         right: 30,
//                                                                         left: 30),
//                                                                     child: CustomFlatButton(
//                                                                         onPressed:
//                                                                             () =>
//                                                                                 {
//                                                                                   Navigator.of(context).pop()
//                                                                                 },
//                                                                         color: AppTheme
//                                                                             .buttonColor,
//                                                                         text:
//                                                                             "Retry"),
//                                                                   )
//                                                                 ],
//                                                               ),
//                                                             );
//                                                           }
//                                                         }
//
//                                                         print(response.body
//                                                             .toString());
//                                                         //return false;
//                                                       } on Exception catch (_, exce) {
//                                                         throw Exception(exce);
//                                                       } finally {
//                                                         client.close();
//                                                       }
//                                                     },
//                                                     child: const Text("DECLINE"),
//                                                   ),
//                                                 )
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 )
//                               : Container();
//                         },
//                       ),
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
//         title: const Text("Basic Info "),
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
//                       "Date of Birth ",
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
//                 initialValue: dob,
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
//                       "Gender ",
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
//                 controller: genderCtrl,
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
//               // const SizedBox(height: 10),
//               // const Row(
//               //   children: [
//               //     Padding(
//               //       padding: EdgeInsets.only(left: 8),
//               //       child: Text(
//               //         "Nationality ",
//               //         textAlign: TextAlign.start,
//               //       ),
//               //     ),
//               //     Padding(
//               //       padding: EdgeInsets.only(bottom: 3),
//               //       child: Text(
//               //         "*",
//               //         style: TextStyle(color: Colors.red),
//               //         textAlign: TextAlign.start,
//               //       ),
//               //     ),
//               //   ],
//               // ),
//               //
//               // const SizedBox(height: 4),
//               // FormBuilderTextField(
//               //       cursorColor: Colors.black,
//               //   readOnly: true,
//               //   name: 'title',
//               //   controller: nationalityCtrl,
//               //   textCapitalization: TextCapitalization.words,
//               //   decoration: buildInputDecoration(
//               //     context,
//               //     inputLabel: "",
//               //     inputHint: '',
//               //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//               //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//               //   ),
//               //   validator: FormBuilderValidators.compose([
//               //     FormBuilderValidators.required(
//               //         errorText: "Please enter first name"),
//               //   ]),
//               // ),
//               const SizedBox(height: 10),
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "KRA pin ",
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 4),
//               FormBuilderTextField(
//                 cursorColor: Colors.black,
//                 name: 'kra_pin',
//                 readOnly: true,
//                 controller: tinCtrl,
//                 decoration: buildInputDecoration(
//                   context,
//                   inputLabel: "",
//                   inputHint: '',
//                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "Marital Status ",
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
//                 controller: mStatusCtrl,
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
//               _spouseNameVisible
//                   ? Container(
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Row(
//                             children: [
//                               Padding(
//                                 padding: EdgeInsets.only(left: 8),
//                                 child: Text(
//                                   "Spouse name ",
//                                   textAlign: TextAlign.start,
//                                 ),
//                               ),
//                               Padding(
//                                 padding: EdgeInsets.only(bottom: 3),
//                                 child: Text(
//                                   "*",
//                                   style: TextStyle(color: Colors.red),
//                                   textAlign: TextAlign.start,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 4),
//                           FormBuilderTextField(
//                             cursorColor: Colors.black,
//                             name: 'spouse_name',
//                             readOnly: true,
//                             controller: sNameCtrl,
//                             decoration: buildInputDecoration(
//                               context,
//                               inputLabel: "",
//                               inputHint: '',
//                               backgroundColor:
//                                   const Color.fromRGBO(253, 253, 255, 1),
//                               borderColor:
//                                   const Color.fromRGBO(0, 0, 235, 0.11),
//                             ),
//                             validator: FormBuilderValidators.compose([
//                               FormBuilderValidators.required(
//                                   errorText: "Please enter spouse name"),
//                             ]),
//                           ),
//                           const SizedBox(height: 10)
//                         ],
//                       ),
//                     )
//                   : Container()
//             ],
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 1 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 1,
//         title: const Text("Contact "),
//         content: SafeArea(
//           child: SingleChildScrollView(
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   //Phone number
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Phone number ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'first_name',
//                     controller: phoneCtrl,
//                     keyboardType: TextInputType.phone,
//                     autovalidateMode: AutovalidateMode.onUserInteraction,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter phone number"),
//                       FormBuilderValidators.minLength(9),
//                       FormBuilderValidators.maxLength(9)
//                     ]),
//                   ),
//
//                   const SizedBox(height: 10),
//                   //Property type
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Property type ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: pTypesCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   //Address Type
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Address type ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: aTypesCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   //Current Home
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Current home ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'current_home',
//                     controller: cHomeCtrl,
//                     readOnly: true,
//                     minLines: 1,
//                     maxLines: 5,
//                     keyboardType: TextInputType.text,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter current home"),
//                     ]),
//                   ),
//
//                   const SizedBox(height: 10),
//                   //Business address
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Business Address ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'current_home',
//                     controller: bAddressCtrl,
//                     readOnly: true,
//                     keyboardType: TextInputType.text,
//                     minLines: 1,
//                     maxLines: 5,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter business address"),
//                     ]),
//                   ),
//
//                   const SizedBox(height: 10),
//                   //Business description
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Business description ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'current_home',
//                     controller: bDescriptionCtrl,
//                     readOnly: true,
//                     keyboardType: TextInputType.text,
//                     minLines: 1,
//                     maxLines: 5,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter business address"),
//                     ]),
//                   ),
//                   const SizedBox(height: 4),
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Micro Loan Product",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'micro_loan_product',
//                     controller: lnProductCtrl,
//                     readOnly: true,
//                     keyboardType: TextInputType.text,
//                     minLines: 1,
//                     maxLines: 5,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter Micro Loan Product"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   //PO BOX
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "PO BOX ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'po_box',
//                     controller: pBoxCtrl,
//                     readOnly: true,
//                     keyboardType: TextInputType.text,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   //District
//
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Village / Estate ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: districtCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   //City
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Town ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: cityCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   //State
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "County ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: stateCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   // //Country
//                   // const Row(
//                   //   children: [
//                   //     Padding(
//                   //       padding: EdgeInsets.only(left: 8),
//                   //       child: Text(
//                   //         "Country ",
//                   //         textAlign: TextAlign.start,
//                   //       ),
//                   //     ),
//                   //     Padding(
//                   //       padding: EdgeInsets.only(bottom: 3),
//                   //       child: Text(
//                   //         "*",
//                   //         style: TextStyle(color: Colors.red),
//                   //         textAlign: TextAlign.start,
//                   //       ),
//                   //     ),
//                   //   ],
//                   // ),
//                   //
//                   // const SizedBox(height: 4),
//                   // FormBuilderTextField(
//                   //   cursorColor: Colors.black,
//                   //   readOnly: true,
//                   //   name: 'title',
//                   //   controller: countryCtrl,
//                   //   textCapitalization: TextCapitalization.words,
//                   //   decoration: buildInputDecoration(
//                   //     context,
//                   //     inputLabel: "",
//                   //     inputHint: '',
//                   //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   //   ),
//                   //   validator: FormBuilderValidators.compose([
//                   //     FormBuilderValidators.required(
//                   //         errorText: "Please enter first name"),
//                   //   ]),
//                   // ),
//                   // const SizedBox(height: 10),
//                   //ADDRESS FROM DATE
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "When did the customer start living in the address ",
//                           style: TextStyle(color: AppTheme.buttonColor),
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
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     initialValue: currentCustomer?.addressFromDate,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 2 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 2,
//         title: const Text("Id "),
//         content: Column(
//           mainAxisSize: MainAxisSize.max,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const SizedBox(height: 10),
// // address type
//             const Row(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(left: 8),
//                   child: Text(
//                     "ID type ",
//                     textAlign: TextAlign.start,
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 3),
//                   child: Text(
//                     "*",
//                     style: TextStyle(color: Colors.red),
//                     textAlign: TextAlign.start,
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 4),
//             FormBuilderTextField(
//               cursorColor: Colors.black,
//               readOnly: true,
//               name: 'title',
//               controller: idTypesCtrl,
//               textCapitalization: TextCapitalization.words,
//               decoration: buildInputDecoration(
//                 context,
//                 inputLabel: "",
//                 inputHint: '',
//                 backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                 borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//               ),
//               validator: FormBuilderValidators.compose([
//                 FormBuilderValidators.required(
//                     errorText: "Please enter first name"),
//               ]),
//             ),
//             const SizedBox(height: 10),
//             //NATIONAL ID NO
//             const SizedBox(height: 10),
//             const Row(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(left: 8),
//                   child: Text(
//                     "ID number ",
//                     textAlign: TextAlign.start,
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 3),
//                   child: Text(
//                     "*",
//                     style: TextStyle(color: Colors.red),
//                     textAlign: TextAlign.start,
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 4),
//             FormBuilderTextField(
//               cursorColor: Colors.black,
//               name: 'id_no',
//               readOnly: true,
//               controller: idNoCtrl,
//               keyboardType: TextInputType.number,
//               decoration: buildInputDecoration(
//                 context,
//                 inputLabel: "",
//                 inputHint: '',
//                 backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                 borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//               ),
//               validator: FormBuilderValidators.compose([
//                 FormBuilderValidators.required(
//                     errorText: "Please enter id number"),
//               ]),
//             ),
//
//             const SizedBox(height: 10),
//
//             // Fetch Images button - triggers FCI endpoint to load ID front, ID back, passport, signature
//             Padding(
//               padding: const EdgeInsets.only(bottom: 16.0),
//               child: Material(
//                 elevation: 2,
//                 shadowColor: Colors.black26,
//                 borderRadius: BorderRadius.circular(12),
//                 child: InkWell(
//                   onTap: _fetchingImages || workflowID.isEmpty
//                       ? null
//                       : _fetchImages,
//                   borderRadius: BorderRadius.circular(12),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 24, vertical: 14),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       color: _fetchingImages || workflowID.isEmpty
//                           ? AppTheme.buttonColor.withOpacity(0.5)
//                           : AppTheme.buttonColor,
//                       border: Border.all(
//                         color: AppTheme.buttonColor,
//                         width: 1.5,
//                       ),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         if (_fetchingImages)
//                           const SizedBox(
//                             width: 20,
//                             height: 20,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               valueColor:
//                                   AlwaysStoppedAnimation<Color>(Colors.white),
//                             ),
//                           )
//                         else
//                           const Icon(Icons.cloud_download_rounded,
//                               color: Colors.white, size: 22),
//                         const SizedBox(width: 10),
//                         Text(
//                           _fetchingImages
//                               ? 'Fetching images...'
//                               : 'Fetch Images',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w600,
//                             fontSize: 15,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//             //ID IMAGES
//             Row(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     // image: const DecorationImage(image: AssetImage("assets/images/image_placeholder.png"), scale: .7),
//                     borderRadius: const BorderRadius.all(Radius.circular(10)),
//                     border: Border.all(
//                       color: const Color.fromRGBO(219, 219, 219, 1),
//                       width: 2.0,
//                     ),
//                   ),
//                   width: kIsWeb
//                       ? MediaQuery.of(context).size.width * .34
//                       : MediaQuery.of(context).size.width * .40,
//                   height: kIsWeb
//                       ? MediaQuery.of(context).size.width * .30
//                       : MediaQuery.of(context).size.width * .33,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       (_fetchedImages?.idImageFront.isNotEmpty == true ||
//                               selectedIdFrontImage != null)
//                           ? kIsWeb
//                               ? Padding(
//                                   padding: const EdgeInsets.all(20.0),
//                                   child: Image.memory(
//                                     base64Decode((_fetchedImages
//                                                 ?.idImageFront.isNotEmpty ==
//                                             true
//                                         ? _fetchedImages!.idImageFront
//                                         : selectedIdFrontImage)!),
//                                     width:
//                                         MediaQuery.of(context).size.width * .30,
//                                     height:
//                                         MediaQuery.of(context).size.width * .18,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 )
//                               : _capturedIdFrontImage != null
//                                   ? InkWell(
//                                       onTap: () {
//                                         OpenFile.open(
//                                             _capturedIdFrontImage?.path);
//                                       },
//                                       child: Image.file(
//                                         _capturedIdFrontImage!,
//                                         width: kIsWeb
//                                             ? MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .175
//                                             : MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .38,
//                                         height: kIsWeb
//                                             ? MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .155
//                                             : MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .30,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     )
//                                   : Image(
//                                       image: const AssetImage(
//                                           "assets/images/image_placeholder.png"),
//                                       height:
//                                           MediaQuery.of(context).size.width *
//                                               .20,
//                                     )
//                           :
//                           // Signature
//
//                           Image(
//                               image: const AssetImage(
//                                   "assets/images/image_placeholder.png"),
//                               height: MediaQuery.of(context).size.width * .20,
//                             ),
//                       // if(!kIsWeb)
//                       // Padding(
//                       //   padding: const EdgeInsets.only(
//                       //       right: 20, left: 20, bottom: 20),
//                       //   child: Row(
//                       //     children: [
//                       //       Expanded(
//                       //         child: ElevatedButton(
//                       //           onPressed: () {
//                       //             requestPermissions();
//                       //             _showImageSourceDialog(type: 'id_front');
//                       //           },
//                       //           child: const Text('Capture id front'),
//                       //         ),
//                       //       ),
//                       //     ],
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(
//                   width: 8,
//                 ),
//                 InkWell(
//                   onTap: () {
//                     requestPermissions();
//                     _showImageSourceDialog(type: 'id_back');
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       //image: const DecorationImage(image: AssetImage("assets/images/signature_placeholder.png")),
//                       borderRadius: const BorderRadius.all(Radius.circular(10)),
//                       border: Border.all(
//                         color: const Color.fromRGBO(219, 219, 219, 1),
//                         width: 2.0,
//                       ),
//                     ),
//                     width: kIsWeb
//                         ? MediaQuery.of(context).size.width * .34
//                         : MediaQuery.of(context).size.width * .40,
//                     height: kIsWeb
//                         ? MediaQuery.of(context).size.width * .30
//                         : MediaQuery.of(context).size.width * .33,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         (_fetchedImages?.idImageBack.isNotEmpty == true ||
//                                 selectedIdBackImage != null)
//                             ? kIsWeb
//                                 ? Padding(
//                                     padding: const EdgeInsets.all(20.0),
//                                     child: Image.memory(
//                                       base64Decode((_fetchedImages
//                                                   ?.idImageBack.isNotEmpty ==
//                                               true
//                                           ? _fetchedImages!.idImageBack
//                                           : selectedIdBackImage)!),
//                                       width: MediaQuery.of(context).size.width *
//                                           .30,
//                                       height:
//                                           MediaQuery.of(context).size.width *
//                                               .20,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   )
//                                 : _capturedIdBackImage != null
//                                     ? InkWell(
//                                         onTap: () {
//                                           OpenFile.open(
//                                               _capturedIdBackImage?.path);
//                                         },
//                                         child: Image.file(
//                                           _capturedIdBackImage!,
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .375,
//                                           height: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .30,
//                                           fit: BoxFit.cover,
//                                         ),
//                                       )
//                                     : Image(
//                                         image: const AssetImage(
//                                             "assets/images/image_placeholder.png"),
//                                         height:
//                                             MediaQuery.of(context).size.width *
//                                                 .20,
//                                       )
//                             :
//                             // Signature
//
//                             Image(
//                                 image: const AssetImage(
//                                     "assets/images/image_placeholder.png"),
//                                 height: MediaQuery.of(context).size.width * .20,
//                               ),
//                         // if(!kIsWeb)
//                         // Padding(
//                         //   padding: const EdgeInsets.only(
//                         //       right: 20, left: 20, bottom: 20),
//                         //   child: Row(
//                         //     children: [
//                         //       Expanded(
//                         //         child: ElevatedButton(
//                         //           onPressed: () {
//                         //             requestPermissions();
//                         //             _showImageSourceDialog(type: 'id_back');
//                         //           },
//                         //           child: const Text('Capture id back'),
//                         //         ),
//                         //       ),
//                         //     ],
//                         //   ),
//                         // ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//       Step(
//         state: currentStep > 3 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 3,
//         title: const Text("Acquisition "),
//         content: SafeArea(
//           child: SingleChildScrollView(
//             child: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const SizedBox(height: 10),
// //markte campaign
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Market campaign ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: mCampaignCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
// // Opening Reason
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Opening reason ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: oReasonCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
// // Industry
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Industry sector ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: iSectorCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
// // TAx grouop
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Tax group ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: tGroupCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Loan Limit ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     name: 'ctrl_cr_limit',
//                     controller: cctrlCtrl,
//                     keyboardType: TextInputType.number,
//                     autovalidateMode: AutovalidateMode.onUserInteraction,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please Enter Loan Limit"),
//                       FormBuilderValidators.min(
//                         1,
//                         errorText: "Loan Limit must not be below 1",
//                       ),
//                       FormBuilderValidators.max(
//                         30000,
//                         errorText:
//                             "Loan Limit must not exceed 30,000",
//                       ),
//                     ]),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 4 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 4,
//         title: const Text("Documents "),
//         content: SafeArea(
//           child: SingleChildScrollView(
//             child: Center(
//               child: Column(
//                 children: [
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Document type",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   FormBuilderTextField(
//                     cursorColor: Colors.black,
//                     readOnly: true,
//                     name: 'title',
//                     controller: dTypesCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                     validator: FormBuilderValidators.compose([
//                       FormBuilderValidators.required(
//                           errorText: "Please enter first name"),
//                     ]),
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   if (selectedPDFbase64String == null)
//                     Row(
//                       children: [
//                         Expanded(
//                           child: CustomFlatButton(
//                             onPressed: () async {
//                               _pickPDF();
//                             },
//                             color: AppTheme.buttonColor,
//                             text: "Select pdf",
//                             fontSize: 14,
//                             // icon:isloading?Container(
//                             //   height: 20,
//                             //   width:20,
//                             //   child: const CircularProgressIndicator(
//                             //     color: Colors.white,
//                             //     strokeWidth: 3.0,
//                             //   ),
//                             // ):Container()
//                           ),
//                         ),
//                       ],
//                     ),
//                   if (selectedPDFbase64String != null)
//                     InkWell(
//                       onTap: kIsWeb
//                           ? () {
//                               downloadBase64AsPDF(selectedPDFbase64String!,
//                                   "Uploaded document");
//                             }
//                           : () => OpenFile.open(selectedPDF?.absolute.path)
//                                   .onError((error, stackTrace) {
//                                 print("Error : $error");
//                                 print("Stack : $stackTrace");
//                                 throw Exception("error");
//                               }),
//                       child: ListTile(
//                         leading: const Icon(
//                           Icons.document_scanner_outlined,
//                           size: 45,
//                         ),
//                         title: const Text("Selected document"),
//                         // isThreeLine: true,
//                         subtitle: Text(
//                             "Name: ${kIsWeb ? "Uploaded document" : selectedPDF?.path.split('/').last}"),
//                         // visualDensity:
//                         //     const VisualDensity(horizontal: -4, vertical: -4),
//                         dense: false,
//                         contentPadding: const EdgeInsets.symmetric(
//                             vertical: 5, horizontal: 10),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           side: const BorderSide(
//                             color: Color.fromRGBO(0, 0, 235, 0.11),
//                           ),
//                         ),
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 5 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 5,
//         title: const Text("Images"),
//         content: SafeArea(
//           child: SingleChildScrollView(
//             child: Center(
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           requestPermissions();
//                           _showImageSourceDialog(type: "photo");
//                         },
//                         child: Container(
//                           decoration: BoxDecoration(
//                             // image: const DecorationImage(image: AssetImage("assets/images/image_placeholder.png"), scale: .7),
//                             borderRadius:
//                                 const BorderRadius.all(Radius.circular(10)),
//                             border: Border.all(
//                               color: const Color.fromRGBO(219, 219, 219, 1),
//                               width: 2.0,
//                             ),
//                           ),
//                           width: kIsWeb
//                               ? MediaQuery.of(context).size.width * .34
//                               : MediaQuery.of(context).size.width * .40,
//                           height: kIsWeb
//                               ? MediaQuery.of(context).size.width * .30
//                               : MediaQuery.of(context).size.width * .40,
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               (_fetchedImages?.photo.isNotEmpty == true ||
//                                       selectedPhotobas64String != null)
//                                   ? kIsWeb
//                                       ? Padding(
//                                           padding: const EdgeInsets.all(20.0),
//                                           child: Image.memory(
//                                             base64Decode((_fetchedImages
//                                                         ?.photo.isNotEmpty ==
//                                                     true
//                                                 ? _fetchedImages!.photo
//                                                 : selectedPhotobas64String)!),
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .30,
//                                             height: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .20,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         )
//                                       : _capturedPhotoImage != null
//                                           ? InkWell(
//                                               onTap: () {
//                                                 OpenFile.open(
//                                                     _capturedPhotoImage?.path);
//                                               },
//                                               child: Image.file(
//                                                 _capturedPhotoImage!,
//                                                 width: kIsWeb
//                                                     ? MediaQuery.of(context)
//                                                             .size
//                                                             .width *
//                                                         .175
//                                                     : MediaQuery.of(context)
//                                                             .size
//                                                             .width *
//                                                         .375,
//                                                 height: kIsWeb
//                                                     ? MediaQuery.of(context)
//                                                             .size
//                                                             .width *
//                                                         .155
//                                                     : MediaQuery.of(context)
//                                                             .size
//                                                             .width *
//                                                         .20,
//                                                 fit: BoxFit.cover,
//                                               ),
//                                             )
//                                           : Image(
//                                               image: const AssetImage(
//                                                   "assets/images/image_placeholder.png"),
//                                               height: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .20,
//                                             )
//                                   :
//                                   // Signature
//
//                                   Image(
//                                       image: const AssetImage(
//                                           "assets/images/image_placeholder.png"),
//                                       height:
//                                           MediaQuery.of(context).size.width *
//                                               .20,
//                                     ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       InkWell(
//                         onTap: () {
//                           requestPermissions();
//                           _showImageSourceDialog(type: 'signature');
//                         },
//                         child: Container(
//                           decoration: BoxDecoration(
//                             //image: const DecorationImage(image: AssetImage("assets/images/signature_placeholder.png")),
//                             borderRadius:
//                                 const BorderRadius.all(Radius.circular(10)),
//                             border: Border.all(
//                               color: const Color.fromRGBO(219, 219, 219, 1),
//                               width: 2.0,
//                             ),
//                           ),
//                           width: kIsWeb
//                               ? MediaQuery.of(context).size.width * .34
//                               : MediaQuery.of(context).size.width * .40,
//                           height: kIsWeb
//                               ? MediaQuery.of(context).size.width * .30
//                               : MediaQuery.of(context).size.width * .40,
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               (_fetchedImages?.signature.isNotEmpty == true ||
//                                       selectedSignaturebase64String != null)
//                                   ? kIsWeb
//                                       ? Padding(
//                                           padding: const EdgeInsets.all(20.0),
//                                           child: Image.memory(
//                                             base64Decode((_fetchedImages
//                                                         ?.signature
//                                                         .isNotEmpty ==
//                                                     true
//                                                 ? _fetchedImages!.signature
//                                                 : selectedSignaturebase64String)!),
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .30,
//                                             height: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .20,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         )
//                                       : _capturedSignatureImage != null
//                                           ? InkWell(
//                                               onTap: () {
//                                                 OpenFile.open(
//                                                     _capturedSignatureImage
//                                                         ?.path);
//                                               },
//                                               child: Image.file(
//                                                 _capturedSignatureImage!,
//                                                 width: MediaQuery.of(context)
//                                                         .size
//                                                         .width *
//                                                     .375,
//                                                 height: MediaQuery.of(context)
//                                                         .size
//                                                         .width *
//                                                     .20,
//                                                 fit: BoxFit.cover,
//                                               ),
//                                             )
//                                           : Image(
//                                               image: const AssetImage(
//                                                   "assets/images/image_placeholder.png"),
//                                               height: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .20,
//                                             )
//                                   :
//                                   // Signature
//
//                                   Image(
//                                       image: const AssetImage(
//                                           "assets/images/signature_placeholder.png"),
//                                       height:
//                                           MediaQuery.of(context).size.width *
//                                               .20,
//                                     ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 10),
//                   //next button
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 6 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 6,
//         title: const Text("Next of kin"),
//         content: SafeArea(
//           child: Column(
//             children: [
//               choices2.length > 0
//                   ? Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Choice<String>.inline(
//                           clearable: true,
//                           value: ChoiceSingle.value(selectedValue),
//                           onChanged: ChoiceSingle.onChanged(setSelectedValue),
//                           itemCount: choices2.length,
//                           errorBuilder: (state) {
//                             return const Text("Please add next of kin");
//                           },
//                           itemBuilder: (state, i) {
//                             return ChoiceChip(
//                               selected: state.selected(choices2[i].firstName),
//                               onSelected: (value) {
//                                 if (true) {
//                                   kinFnameCtrl.text = choices2[i].firstName;
//                                   kinMnameCtrl.text = choices2[i].middleName;
//                                   kinLnameCtrl.text = choices2[i].lastName;
//                                   kinRelCodeCtrl.text = choices2[i].relCode;
//                                   kinPhoneCtrl.text = choices2[i].phoneNo;
//                                   kinEmailCtrl.text = choices2[i].email;
//                                   kinAddressCtrl.text = choices2[i].addrLine1;
//                                   kinCountyCtrl.text = choices2[i].state;
//                                   kinTownCtrl.text = choices2[i].city;
//                                   showModalBottomSheet(
//                                     isScrollControlled: true,
//                                     isDismissible: false,
//                                     showDragHandle: true,
//                                     enableDrag: false,
//                                     anchorPoint: const Offset(100, 100),
//                                     context: context,
//                                     shape: const RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.only(
//                                         topLeft: Radius.circular(20.0),
//                                         topRight: Radius.circular(20.0),
//                                       ),
//                                     ),
//                                     builder: (BuildContext context) {
//                                       return SingleChildScrollView(
//                                         child: Padding(
//                                           padding: EdgeInsets.only(
//                                             bottom: MediaQuery.of(context)
//                                                 .viewInsets
//                                                 .bottom,
//                                           ),
//                                           child: Container(
//                                             padding: kIsWeb
//                                                 ? EdgeInsets.symmetric(
//                                                     horizontal:
//                                                         MediaQuery.of(context)
//                                                                 .size
//                                                                 .width *
//                                                             0.05,
//                                                     vertical: 0)
//                                                 : const EdgeInsets.all(20.0),
//                                             child: FormBuilder(
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Row(
//                                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                     children: [
//                                                       Text(
//                                                         "Next of Kin Details",
//                                                         style: Theme.of(context)
//                                                             .textTheme
//                                                             .headlineSmall,
//                                                         textAlign: TextAlign.start,
//                                                       ),
//                                                       InkWell(
//                                                         onTap: () =>
//                                                             Navigator.of(context)
//                                                                 .pop(),
//                                                         borderRadius:
//                                                         BorderRadius.circular(24),
//                                                         child: Container(
//                                                           padding:
//                                                           const EdgeInsets.all(8),
//                                                           decoration: BoxDecoration(
//                                                             color: Colors.grey[200],
//                                                             shape: BoxShape.circle,
//                                                             boxShadow: [
//                                                               BoxShadow(
//                                                                 color: Colors.black
//                                                                     .withOpacity(
//                                                                     0.08),
//                                                                 blurRadius: 6,
//                                                                 offset: const Offset(
//                                                                     0, 2),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                           child: Icon(
//                                                             Icons.close,
//                                                             size: 22,
//                                                             color: Colors.grey[800],
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   const SizedBox(
//                                                     height: 30,
//                                                   ),
//                                                   Row(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       Expanded(
//                                                         child: Column(
//                                                           mainAxisSize:
//                                                               MainAxisSize.min,
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                           children: [
//                                                             //first name
//                                                             const Row(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           left:
//                                                                               8),
//                                                                   child: Text(
//                                                                     "First Name ",
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           bottom:
//                                                                               3),
//                                                                   child: Text(
//                                                                     "*",
//                                                                     style: TextStyle(
//                                                                         color: Colors
//                                                                             .red),
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//
//                                                             const SizedBox(
//                                                                 height: 4),
//                                                             Container(
//                                                               width: MediaQuery.of(
//                                                                           context)
//                                                                       .size
//                                                                       .width *
//                                                                   .3,
//                                                               child:
//                                                                   FormBuilderTextField(
//                                                                 cursorColor:
//                                                                     Colors
//                                                                         .black,
//                                                                 name:
//                                                                     'first_name',
//                                                                 controller:
//                                                                     kinFnameCtrl,
//                                                                 textCapitalization:
//                                                                     TextCapitalization
//                                                                         .words,
//                                                                 autovalidateMode:
//                                                                     AutovalidateMode
//                                                                         .onUserInteraction,
//                                                                 decoration:
//                                                                     buildInputDecoration(
//                                                                   context,
//                                                                   inputLabel:
//                                                                       "",
//                                                                   inputHint: '',
//                                                                   backgroundColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                   borderColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                 ),
//                                                                 validator:
//                                                                     FormBuilderValidators
//                                                                         .compose([
//                                                                   FormBuilderValidators
//                                                                       .required(
//                                                                           errorText:
//                                                                               "Please enter first name"),
//                                                                   FormBuilderValidators
//                                                                       .minLength(
//                                                                           3)
//                                                                 ]),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       Expanded(
//                                                         child: Column(
//                                                           mainAxisSize:
//                                                               MainAxisSize.min,
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             //first name
//                                                             const Row(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           left:
//                                                                               8),
//                                                                   child: Text(
//                                                                     "Middle Name ",
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           bottom:
//                                                                               3),
//                                                                   child: Text(
//                                                                     "*",
//                                                                     style: TextStyle(
//                                                                         color: Colors
//                                                                             .red),
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//
//                                                             const SizedBox(
//                                                                 height: 4),
//                                                             Container(
//                                                               width: MediaQuery.of(
//                                                                           context)
//                                                                       .size
//                                                                       .width *
//                                                                   .3,
//                                                               child:
//                                                                   FormBuilderTextField(
//                                                                 cursorColor:
//                                                                     Colors
//                                                                         .black,
//                                                                 name:
//                                                                     'first_name',
//                                                                 controller:
//                                                                     kinMnameCtrl,
//                                                                 textCapitalization:
//                                                                     TextCapitalization
//                                                                         .words,
//                                                                 autovalidateMode:
//                                                                     AutovalidateMode
//                                                                         .onUserInteraction,
//                                                                 decoration:
//                                                                     buildInputDecoration(
//                                                                   context,
//                                                                   inputLabel:
//                                                                       "",
//                                                                   inputHint: '',
//                                                                   backgroundColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                   borderColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                 ),
//                                                                 validator:
//                                                                     FormBuilderValidators
//                                                                         .compose([
//                                                                   FormBuilderValidators
//                                                                       .required(
//                                                                           errorText:
//                                                                               "Please enter first name"),
//                                                                   FormBuilderValidators
//                                                                       .minLength(
//                                                                           3)
//                                                                 ]),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       Expanded(
//                                                         child: Column(
//                                                           mainAxisSize:
//                                                               MainAxisSize.min,
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .end,
//                                                           children: [
//                                                             //first name
//                                                             const Row(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           left:
//                                                                               8),
//                                                                   child: Text(
//                                                                     "Last Name ",
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           bottom:
//                                                                               3),
//                                                                   child: Text(
//                                                                     "*",
//                                                                     style: TextStyle(
//                                                                         color: Colors
//                                                                             .red),
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//
//                                                             const SizedBox(
//                                                                 height: 4),
//                                                             Container(
//                                                               width: MediaQuery.of(
//                                                                           context)
//                                                                       .size
//                                                                       .width *
//                                                                   .3,
//                                                               child:
//                                                                   FormBuilderTextField(
//                                                                 cursorColor:
//                                                                     Colors
//                                                                         .black,
//                                                                 name:
//                                                                     'first_name',
//                                                                 controller:
//                                                                     kinLnameCtrl,
//                                                                 textCapitalization:
//                                                                     TextCapitalization
//                                                                         .words,
//                                                                 autovalidateMode:
//                                                                     AutovalidateMode
//                                                                         .onUserInteraction,
//                                                                 decoration:
//                                                                     buildInputDecoration(
//                                                                   context,
//                                                                   inputLabel:
//                                                                       "",
//                                                                   inputHint: '',
//                                                                   backgroundColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                   borderColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                 ),
//                                                                 validator:
//                                                                     FormBuilderValidators
//                                                                         .compose([
//                                                                   FormBuilderValidators
//                                                                       .required(
//                                                                           errorText:
//                                                                               "Please enter first name"),
//                                                                   FormBuilderValidators
//                                                                       .minLength(
//                                                                           3)
//                                                                 ]),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       // const SizedBox(width: 10),
//                                                       // const Column(
//                                                       //   mainAxisSize: MainAxisSize.min,
//                                                       //   children: [
//                                                       //     //MiddleName
//                                                       //     Row(
//                                                       //       mainAxisSize: MainAxisSize.min,
//                                                       //       children: [
//                                                       //         Padding(
//                                                       //           padding: EdgeInsets.only(left: 8),
//                                                       //           child: Text(
//                                                       //             "Middle Name ",
//                                                       //             textAlign: TextAlign.start,
//                                                       //           ),
//                                                       //         ),
//                                                       //       ],
//                                                       //     ),
//                                                       //
//                                                       //     SizedBox(height: 4),
//                                                       //     // FormBuilderTextField(
//                                                       // cursorColor: Colors.black,
//                                                       //     //   name: 'middle_name',
//                                                       //     //   controller: mnameCtrl,
//                                                       //     //   textCapitalization: TextCapitalization.sentences,
//                                                       //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                                                       //     //   decoration: buildInputDecoration(
//                                                       //     //     context,
//                                                       //     //     inputLabel: "",
//                                                       //     //     inputHint: '',
//                                                       //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                                                       //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                                                       //     //   ),
//                                                       //     //   validator: FormBuilderValidators.compose([]),
//                                                       //     // ),
//                                                       //
//                                                       //   ],
//                                                       // )
//                                                     ],
//                                                   ),
//
//                                                   const SizedBox(height: 10),
//
//                                                   //Relationship
//                                                   const Row(
//                                                     children: [
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 left: 8),
//                                                         child: Text(
//                                                           "Relationship ",
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 bottom: 3),
//                                                         child: Text(
//                                                           "*",
//                                                           style: TextStyle(
//                                                               color:
//                                                                   Colors.red),
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//
//                                                   const SizedBox(height: 4),
//                                                   FormBuilderTextField(
//                                                     cursorColor: Colors.black,
//                                                     name: 'first_name',
//                                                     controller: kinRelCodeCtrl,
//                                                     readOnly: true,
//                                                     keyboardType:
//                                                         TextInputType.phone,
//                                                     autovalidateMode:
//                                                         AutovalidateMode
//                                                             .onUserInteraction,
//                                                     decoration:
//                                                         buildInputDecoration(
//                                                             context,
//                                                             inputLabel: "",
//                                                             inputHint: '',
//                                                             backgroundColor:
//                                                                 const Color.fromRGBO(
//                                                                     253,
//                                                                     253,
//                                                                     255,
//                                                                     1),
//                                                             borderColor:
//                                                                 const Color
//                                                                     .fromRGBO(
//                                                                     0,
//                                                                     0,
//                                                                     235,
//                                                                     0.11),
//                                                             prefixText: '254'),
//                                                     validator:
//                                                         FormBuilderValidators
//                                                             .compose([
//                                                       FormBuilderValidators
//                                                           .required(
//                                                               errorText:
//                                                                   "Please enter phone number"),
//                                                       FormBuilderValidators
//                                                           .minLength(9),
//                                                       FormBuilderValidators
//                                                           .maxLength(9)
//                                                     ]),
//                                                   ),
//                                                   // CustomDropdown(
//                                                   //     hintText: 'Select relationship type',
//                                                   //     items: relationshipTypes,
//                                                   //     controller: kinRelCodeCtrl,
//                                                   //     borderSide: const BorderSide(
//                                                   //         color: Color.fromRGBO(0, 0, 235, 0.11),
//                                                   //         width: 1.0),
//                                                   //     borderRadius: BorderRadius.circular(8.0),
//                                                   //     errorText: "Please select title",
//                                                   //     selectedStyle:
//                                                   //     const TextStyle(fontWeight: FontWeight.normal),
//                                                   //     onChanged: (value) {
//                                                   //       print('Selected search: $value');
//                                                   //       // setState(() {
//                                                   //       //   selectedSearchType = value;
//                                                   //       // });
//                                                   //     }),
//
//                                                   const SizedBox(height: 10),
//
//                                                   //Phone number
//                                                   const Row(
//                                                     children: [
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 left: 8),
//                                                         child: Text(
//                                                           "Phone number ",
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 bottom: 3),
//                                                         child: Text(
//                                                           "*",
//                                                           style: TextStyle(
//                                                               color:
//                                                                   Colors.red),
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//
//                                                   const SizedBox(height: 4),
//                                                   FormBuilderTextField(
//                                                     cursorColor: Colors.black,
//                                                     name: 'first_name',
//                                                     controller: kinPhoneCtrl,
//                                                     keyboardType:
//                                                         TextInputType.phone,
//                                                     autovalidateMode:
//                                                         AutovalidateMode
//                                                             .onUserInteraction,
//                                                     decoration:
//                                                         buildInputDecoration(
//                                                             context,
//                                                             inputLabel: "",
//                                                             inputHint: '',
//                                                             backgroundColor:
//                                                                 const Color.fromRGBO(
//                                                                     253,
//                                                                     253,
//                                                                     255,
//                                                                     1),
//                                                             borderColor:
//                                                                 const Color
//                                                                     .fromRGBO(
//                                                                     0,
//                                                                     0,
//                                                                     235,
//                                                                     0.11),
//                                                             prefixText: '254'),
//                                                     validator:
//                                                         FormBuilderValidators
//                                                             .compose([
//                                                       FormBuilderValidators
//                                                           .required(
//                                                               errorText:
//                                                                   "Please enter phone number"),
//                                                       FormBuilderValidators
//                                                           .minLength(9),
//                                                       FormBuilderValidators
//                                                           .maxLength(9)
//                                                     ]),
//                                                   ),
//
//                                                   const SizedBox(height: 10),
//                                                   //Email Address
//                                                   const Row(
//                                                     children: [
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 left: 8),
//                                                         child: Text(
//                                                           "Email address ",
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//
//                                                   const SizedBox(height: 4),
//                                                   FormBuilderTextField(
//                                                     cursorColor: Colors.black,
//                                                     name: 'first_name',
//                                                     controller: kinEmailCtrl,
//                                                     textCapitalization:
//                                                         TextCapitalization
//                                                             .words,
//                                                     autovalidateMode:
//                                                         AutovalidateMode
//                                                             .onUserInteraction,
//                                                     keyboardType: TextInputType
//                                                         .emailAddress,
//                                                     decoration:
//                                                         buildInputDecoration(
//                                                       context,
//                                                       inputLabel: "",
//                                                       inputHint: '',
//                                                       backgroundColor:
//                                                           const Color.fromRGBO(
//                                                               253, 253, 255, 1),
//                                                       borderColor:
//                                                           const Color.fromRGBO(
//                                                               0, 0, 235, 0.11),
//                                                     ),
//                                                     validator:
//                                                         FormBuilderValidators
//                                                             .compose([
//                                                       FormBuilderValidators.email(
//                                                           errorText:
//                                                               "Invalid email format")
//                                                     ]),
//                                                   ),
//                                                   const SizedBox(height: 10),
//
//                                                   // Address
//                                                   const Row(
//                                                     children: [
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 left: 8),
//                                                         child: Text(
//                                                           "Address ",
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                       Padding(
//                                                         padding:
//                                                             EdgeInsets.only(
//                                                                 bottom: 3),
//                                                         child: Text(
//                                                           "*",
//                                                           style: TextStyle(
//                                                               color:
//                                                                   Colors.red),
//                                                           textAlign:
//                                                               TextAlign.start,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//
//                                                   const SizedBox(height: 4),
//                                                   FormBuilderTextField(
//                                                     cursorColor: Colors.black,
//                                                     name: 'first_name',
//                                                     controller: kinAddressCtrl,
//                                                     textCapitalization:
//                                                         TextCapitalization
//                                                             .words,
//                                                     autovalidateMode:
//                                                         AutovalidateMode
//                                                             .onUserInteraction,
//                                                     keyboardType: TextInputType
//                                                         .emailAddress,
//                                                     decoration:
//                                                         buildInputDecoration(
//                                                       context,
//                                                       inputLabel: "",
//                                                       inputHint: '',
//                                                       backgroundColor:
//                                                           const Color.fromRGBO(
//                                                               253, 253, 255, 1),
//                                                       borderColor:
//                                                           const Color.fromRGBO(
//                                                               0, 0, 235, 0.11),
//                                                     ),
//                                                     validator:
//                                                         FormBuilderValidators
//                                                             .compose([
//                                                       FormBuilderValidators
//                                                           .required(
//                                                               errorText:
//                                                                   "Please enter address")
//                                                     ]),
//                                                   ),
//                                                   const SizedBox(height: 10),
//
//                                                   Row(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       Expanded(
//                                                         child: Column(
//                                                           mainAxisSize:
//                                                               MainAxisSize.min,
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                           children: [
//                                                             //first name
//                                                             const Row(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           left:
//                                                                               8),
//                                                                   child: Text(
//                                                                     "Town ",
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           bottom:
//                                                                               3),
//                                                                   child: Text(
//                                                                     "*",
//                                                                     style: TextStyle(
//                                                                         color: Colors
//                                                                             .red),
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//
//                                                             const SizedBox(
//                                                                 height: 4),
//                                                             FormBuilderTextField(
//                                                               cursorColor:
//                                                                   Colors.black,
//                                                               name:
//                                                                   'first_name',
//                                                               controller:
//                                                                   kinTownCtrl,
//                                                               readOnly: true,
//                                                               keyboardType:
//                                                                   TextInputType
//                                                                       .phone,
//                                                               autovalidateMode:
//                                                                   AutovalidateMode
//                                                                       .onUserInteraction,
//                                                               decoration: buildInputDecoration(
//                                                                   context,
//                                                                   inputLabel:
//                                                                       "",
//                                                                   inputHint: '',
//                                                                   backgroundColor:
//                                                                       const Color.fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                   borderColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                   prefixText:
//                                                                       '254'),
//                                                               validator:
//                                                                   FormBuilderValidators
//                                                                       .compose([
//                                                                 FormBuilderValidators
//                                                                     .required(
//                                                                         errorText:
//                                                                             "Please enter phone number"),
//                                                                 FormBuilderValidators
//                                                                     .minLength(
//                                                                         9),
//                                                                 FormBuilderValidators
//                                                                     .maxLength(
//                                                                         9)
//                                                               ]),
//                                                             ),
//                                                             // Container(
//                                                             //   width: MediaQuery.of(context).size.width * .45,
//                                                             //   child: CustomDropdown.search(
//                                                             //       hintText: 'Select town',
//                                                             //       items: cities,
//                                                             //       controller: kinTownCtrl,
//                                                             //       borderSide: const BorderSide(
//                                                             //           color: Color.fromRGBO(0, 0, 235, 0.11),
//                                                             //           width: 1.0),
//                                                             //       borderRadius: BorderRadius.circular(8.0),
//                                                             //       errorText: "Please select city",
//                                                             //       selectedStyle:
//                                                             //       const TextStyle(fontWeight: FontWeight.normal),
//                                                             //       onChanged: (value) {
//                                                             //         print('Selected search: $value');
//                                                             //
//                                                             //         // setState(() {
//                                                             //         //   selectedSearchType = value;
//                                                             //         // });
//                                                             //       }),
//                                                             // ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       Expanded(
//                                                         child: Column(
//                                                           mainAxisSize:
//                                                               MainAxisSize.min,
//                                                           crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .end,
//                                                           children: [
//                                                             //first name
//                                                             const Row(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               children: [
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           left:
//                                                                               8),
//                                                                   child: Text(
//                                                                     "County ",
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                                 Padding(
//                                                                   padding: EdgeInsets
//                                                                       .only(
//                                                                           bottom:
//                                                                               3),
//                                                                   child: Text(
//                                                                     "*",
//                                                                     style: TextStyle(
//                                                                         color: Colors
//                                                                             .red),
//                                                                     textAlign:
//                                                                         TextAlign
//                                                                             .start,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//
//                                                             const SizedBox(
//                                                                 height: 4),
//                                                             FormBuilderTextField(
//                                                               cursorColor:
//                                                                   Colors.black,
//                                                               name:
//                                                                   'first_name',
//                                                               controller:
//                                                                   kinCountyCtrl,
//                                                               readOnly: true,
//                                                               keyboardType:
//                                                                   TextInputType
//                                                                       .phone,
//                                                               autovalidateMode:
//                                                                   AutovalidateMode
//                                                                       .onUserInteraction,
//                                                               decoration: buildInputDecoration(
//                                                                   context,
//                                                                   inputLabel:
//                                                                       "",
//                                                                   inputHint: '',
//                                                                   backgroundColor:
//                                                                       const Color.fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                   borderColor:
//                                                                       const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                   prefixText:
//                                                                       '254'),
//                                                               validator:
//                                                                   FormBuilderValidators
//                                                                       .compose([
//                                                                 FormBuilderValidators
//                                                                     .required(
//                                                                         errorText:
//                                                                             "Please enter phone number"),
//                                                                 FormBuilderValidators
//                                                                     .minLength(
//                                                                         9),
//                                                                 FormBuilderValidators
//                                                                     .maxLength(
//                                                                         9)
//                                                               ]),
//                                                             ),
//                                                             // Container(
//                                                             //   width: MediaQuery.of(context).size.width * .45,
//                                                             //   child: CustomDropdown.search(
//                                                             //       hintText: 'Select county',
//                                                             //       items: states,
//                                                             //       controller: kinCountyCtrl,
//                                                             //       borderSide: const BorderSide(
//                                                             //           color: Color.fromRGBO(0, 0, 235, 0.11),
//                                                             //           width: 1.0),
//                                                             //       borderRadius: BorderRadius.circular(8.0),
//                                                             //       errorText: "Please select state",
//                                                             //       selectedStyle:
//                                                             //       const TextStyle(fontWeight: FontWeight.normal),
//                                                             //       onChanged: (value) {
//                                                             //         print('Selected search: $value');
//                                                             //
//                                                             //         // setState(() {
//                                                             //         //   selectedSearchType = value;
//                                                             //         // });
//                                                             //       }),
//                                                             // ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                       // const SizedBox(width: 10),
//                                                       // const Column(
//                                                       //   mainAxisSize: MainAxisSize.min,
//                                                       //   children: [
//                                                       //     //MiddleName
//                                                       //     Row(
//                                                       //       mainAxisSize: MainAxisSize.min,
//                                                       //       children: [
//                                                       //         Padding(
//                                                       //           padding: EdgeInsets.only(left: 8),
//                                                       //           child: Text(
//                                                       //             "Middle Name ",
//                                                       //             textAlign: TextAlign.start,
//                                                       //           ),
//                                                       //         ),
//                                                       //       ],
//                                                       //     ),
//                                                       //
//                                                       //     SizedBox(height: 4),
//                                                       //     // FormBuilderTextField(
//                                                       // cursorColor: Colors.black,
//                                                       //     //   name: 'middle_name',
//                                                       //     //   controller: mnameCtrl,
//                                                       //     //   textCapitalization: TextCapitalization.sentences,
//                                                       //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                                                       //     //   decoration: buildInputDecoration(
//                                                       //     //     context,
//                                                       //     //     inputLabel: "",
//                                                       //     //     inputHint: '',
//                                                       //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                                                       //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                                                       //     //   ),
//                                                       //     //   validator: FormBuilderValidators.compose([]),
//                                                       //     // ),
//                                                       //
//                                                       //   ],
//                                                       // )
//                                                     ],
//                                                   ),
//
//                                                   const SizedBox(height: 50),
//
//                                                   const SizedBox(
//                                                     height: 70,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   );
//                                 }
//                               },
//                               label: Text(
//                                   "${choices2[i].firstName} ${choices2[i].middleName}"),
//                               shape: const RoundedRectangleBorder(
//                                   side: BorderSide(color: Color(0xFF2A8068)),
//                                   borderRadius:
//                                       BorderRadius.all(Radius.circular(4))),
//                             );
//                           },
//                           listBuilder: ChoiceList.createScrollable(
//                             spacing: 10,
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 0,
//                               vertical: 15,
//                             ),
//                           ),
//                         ),
//                       ],
//                     )
//                   : ListTile(
//                       title: const Text("No next of kin has been added yet"),
//                       visualDensity:
//                           const VisualDensity(horizontal: -4, vertical: -4),
//                       dense: false,
//                       contentPadding: const EdgeInsets.symmetric(
//                           vertical: 3, horizontal: 10),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                         side: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11),
//                         ),
//                       ),
//                     ),
//
//               const SizedBox(height: 10),
//               //next button
//             ],
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 7 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 7,
//         title: const Text("Collateral Info"),
//         content: SafeArea(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).viewInsets.bottom,
//               ),
//               child: Container(
//                 padding: kIsWeb
//                     ? EdgeInsets.symmetric(
//                         horizontal: MediaQuery.of(context).size.width * 0.05,
//                         vertical: 0)
//                     : const EdgeInsets.all(10.0),
//                 child: FormBuilder(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Collateral type ",
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(bottom: 3),
//                             child: Text(
//                               "*",
//                               style: TextStyle(color: Colors.red),
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 4),
//                       FormBuilderTextField(
//                         cursorColor: Colors.black,
//                         name: 'id_no',
//                         readOnly: true,
//                         controller: collateralTypeCtrl,
//                         autovalidateMode: AutovalidateMode.onUserInteraction,
//                         decoration: buildInputDecoration(
//                           context,
//                           inputLabel: "",
//                           inputHint: '',
//                           backgroundColor:
//                               const Color.fromRGBO(253, 253, 255, 1),
//                           borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                         ),
//                       ),
//                       // CustomDropdown.search(
//                       //     hintText: 'Select collateral type',
//                       //     items: collateralTypes,
//                       //     controller: collateralTypeCtrl,
//                       //     borderSide: const BorderSide(
//                       //         color: Color.fromRGBO(0, 0, 235, 0.11),
//                       //         width: 1.0),
//                       //     borderRadius: BorderRadius.circular(8.0),
//                       //     errorText: "Please select collateral type",
//                       //     selectedStyle:
//                       //     const TextStyle(fontWeight: FontWeight.normal),
//                       //     onChanged: (value) {
//                       //
//                       //       print('Selected collateral desc: ${collaterals?.where((element) => element.code == collateralTypeCtrl.value.text).first.description}');
//                       //
//                       //       // setState(() {
//                       //       //   selectedSearchType = value;
//                       //       // });
//                       //     }),
//                       SizedBox(
//                         height: 10,
//                       ),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 //first name
//                                 const Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(left: 8),
//                                       child: Text(
//                                         "Market Value ",
//                                         textAlign: TextAlign.start,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 Container(
//                                   width:
//                                       MediaQuery.of(context).size.width * .40,
//                                   child: FormBuilderTextField(
//                                     cursorColor: Colors.black,
//                                     name: 'market_value',
//                                     readOnly: true,
//                                     controller: collateralMvalueCtrl,
//                                     keyboardType: TextInputType.number,
//                                     autovalidateMode:
//                                         AutovalidateMode.onUserInteraction,
//                                     decoration: buildInputDecoration(
//                                       context,
//                                       inputLabel: "",
//                                       inputHint: '',
//                                       backgroundColor: const Color.fromRGBO(
//                                           253, 253, 255, 1),
//                                       borderColor:
//                                           const Color.fromRGBO(0, 0, 235, 0.11),
//                                     ),
//                                     validator: FormBuilderValidators.compose([
//                                       FormBuilderValidators.required(
//                                           errorText:
//                                               "Please enter market value"),
//                                     ]),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             width: 10,
//                           ),
//                           Expanded(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 //first name
//                                 const Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(left: 8),
//                                       child: Text(
//                                         "Forced Value ",
//                                         textAlign: TextAlign.start,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 Container(
//                                   width:
//                                       MediaQuery.of(context).size.width * .40,
//                                   child: FormBuilderTextField(
//                                     cursorColor: Colors.black,
//                                     name: 'forced_value',
//                                     readOnly: true,
//                                     controller: collateralFvalueCtrl,
//                                     keyboardType: TextInputType.number,
//                                     autovalidateMode:
//                                         AutovalidateMode.onUserInteraction,
//                                     decoration: buildInputDecoration(
//                                       context,
//                                       inputLabel: "",
//                                       inputHint: '',
//                                       backgroundColor: const Color.fromRGBO(
//                                           253, 253, 255, 1),
//                                       borderColor:
//                                           const Color.fromRGBO(0, 0, 235, 0.11),
//                                     ),
//                                     validator: FormBuilderValidators.compose([
//                                       FormBuilderValidators.required(
//                                           errorText:
//                                               "Please enter forced value"),
//                                     ]),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           // const SizedBox(width: 10),
//                           // const Column(
//                           //   mainAxisSize: MainAxisSize.min,
//                           //   children: [
//                           //     //MiddleName
//                           //     Row(
//                           //       mainAxisSize: MainAxisSize.min,
//                           //       children: [
//                           //         Padding(
//                           //           padding: EdgeInsets.only(left: 8),
//                           //           child: Text(
//                           //             "Middle Name ",
//                           //             textAlign: TextAlign.start,
//                           //           ),
//                           //         ),
//                           //       ],
//                           //     ),
//                           //
//                           //     SizedBox(height: 4),
//                           //     // FormBuilderTextField(
//                           // cursorColor: Colors.black,
//                           //     //   name: 'middle_name',
//                           //     //   controller: mnameCtrl,
//                           //     //   textCapitalization: TextCapitalization.sentences,
//                           //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                           //     //   decoration: buildInputDecoration(
//                           //     //     context,
//                           //     //     inputLabel: "",
//                           //     //     inputHint: '',
//                           //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                           //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                           //     //   ),
//                           //     //   validator: FormBuilderValidators.compose([]),
//                           //     // ),
//                           //
//                           //   ],
//                           // )
//                         ],
//                       ),
//
//                       const SizedBox(height: 10),
//
//                       // Address
//                       const Row(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Address ",
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(bottom: 3),
//                             child: Text(
//                               "*",
//                               style: TextStyle(color: Colors.red),
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 4),
//                       FormBuilderTextField(
//                         cursorColor: Colors.black,
//                         name: 'collateral_address',
//                         controller: collateralAddressCtrl,
//                         textCapitalization: TextCapitalization.words,
//                         autovalidateMode: AutovalidateMode.onUserInteraction,
//                         keyboardType: TextInputType.emailAddress,
//                         decoration: buildInputDecoration(
//                           context,
//                           inputLabel: "",
//                           inputHint: '',
//                           backgroundColor:
//                               const Color.fromRGBO(253, 253, 255, 1),
//                           borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                         ),
//                         validator: FormBuilderValidators.compose([
//                           FormBuilderValidators.required(
//                               errorText: "Please enter address")
//                         ]),
//                       ),
//                       const SizedBox(height: 10),
//
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 //first name
//                                 const Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(left: 8),
//                                       child: Text(
//                                         "Town ",
//                                         textAlign: TextAlign.start,
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding: EdgeInsets.only(bottom: 3),
//                                       child: Text(
//                                         "*",
//                                         style: TextStyle(color: Colors.red),
//                                         textAlign: TextAlign.start,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 FormBuilderTextField(
//                                   cursorColor: Colors.black,
//                                   name: 'id_no',
//                                   readOnly: true,
//                                   controller: collateralTownCtrl,
//                                   autovalidateMode:
//                                       AutovalidateMode.onUserInteraction,
//                                   decoration: buildInputDecoration(
//                                     context,
//                                     inputLabel: "",
//                                     inputHint: '',
//                                     backgroundColor:
//                                         const Color.fromRGBO(253, 253, 255, 1),
//                                     borderColor:
//                                         const Color.fromRGBO(0, 0, 235, 0.11),
//                                   ),
//                                 ),
//                                 // Container(
//                                 //   width: MediaQuery.of(context).size.width * .44,
//                                 //   child: CustomDropdown.search(
//                                 //       hintText: 'Select town',
//                                 //       items: cities,
//                                 //       controller: collateralTownCtrl,
//                                 //       borderSide: const BorderSide(
//                                 //           color: Color.fromRGBO(0, 0, 235, 0.11),
//                                 //           width: 1.0),
//                                 //       borderRadius: BorderRadius.circular(8.0),
//                                 //       errorText: "Please select city",
//                                 //       selectedStyle:
//                                 //       const TextStyle(fontWeight: FontWeight.normal),
//                                 //       onChanged: (value) {
//                                 //         print('Selected search: $value');
//                                 //
//                                 //         // setState(() {
//                                 //         //   selectedSearchType = value;
//                                 //         // });
//                                 //       }),
//                                 // ),
//                               ],
//                             ),
//                           ),
//
//                           // const SizedBox(width: 10),
//                           // const Column(
//                           //   mainAxisSize: MainAxisSize.min,
//                           //   children: [
//                           //     //MiddleName
//                           //     Row(
//                           //       mainAxisSize: MainAxisSize.min,
//                           //       children: [
//                           //         Padding(
//                           //           padding: EdgeInsets.only(left: 8),
//                           //           child: Text(
//                           //             "Middle Name ",
//                           //             textAlign: TextAlign.start,
//                           //           ),
//                           //         ),
//                           //       ],
//                           //     ),
//                           //
//                           //     SizedBox(height: 4),
//                           //     // FormBuilderTextField(
//                           // cursorColor: Colors.black,
//                           //     //   name: 'middle_name',
//                           //     //   controller: mnameCtrl,
//                           //     //   textCapitalization: TextCapitalization.sentences,
//                           //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                           //     //   decoration: buildInputDecoration(
//                           //     //     context,
//                           //     //     inputLabel: "",
//                           //     //     inputHint: '',
//                           //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                           //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                           //     //   ),
//                           //     //   validator: FormBuilderValidators.compose([]),
//                           //     // ),
//                           //
//                           //   ],
//                           // )
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//
//                       const Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Village / Estate ",
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(bottom: 3),
//                             child: Text(
//                               "*",
//                               style: TextStyle(color: Colors.red),
//                               textAlign: TextAlign.start,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 4),
//                       FormBuilderTextField(
//                         cursorColor: Colors.black,
//                         name: 'id_no',
//                         readOnly: true,
//                         controller: collateralDistrictCtrl,
//                         autovalidateMode: AutovalidateMode.onUserInteraction,
//                         decoration: buildInputDecoration(
//                           context,
//                           inputLabel: "",
//                           inputHint: '',
//                           backgroundColor:
//                               const Color.fromRGBO(253, 253, 255, 1),
//                           borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                         ),
//                       ),
//                       // CustomDropdown.search(
//                       //     hintText: 'Select district',
//                       //     items: districts,
//                       //     controller: collateralDistrictCtrl,
//                       //     borderSide: const BorderSide(
//                       //         color: Color.fromRGBO(0, 0, 235, 0.11),
//                       //         width: 1.0),
//                       //     borderRadius: BorderRadius.circular(8.0),
//                       //     errorText: "Please select district",
//                       //     selectedStyle:
//                       //     const TextStyle(fontWeight: FontWeight.normal),
//                       //     onChanged: (value) {
//                       //       print('Selected search: $value');
//                       //
//                       //       // setState(() {
//                       //       //   selectedSearchType = value;
//                       //       // });
//                       //     }),
//                       const SizedBox(height: 20),
//
//                       // Row(
//                       //   crossAxisAlignment: CrossAxisAlignment.start,
//                       //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       //   children: [
//                       //     Expanded(
//                       //       child: Column(
//                       //         mainAxisSize: MainAxisSize.min,
//                       //         crossAxisAlignment: CrossAxisAlignment.start,
//                       //         children: [
//                       //           //first name
//                       //           const Row(
//                       //             mainAxisSize: MainAxisSize.min,
//                       //             children: [
//                       //               Padding(
//                       //                 padding: EdgeInsets.only(left: 8),
//                       //                 child: Text(
//                       //                   "Collateral Issue Date ",
//                       //                   textAlign: TextAlign.start,
//                       //                 ),
//                       //               ),
//                       //               Padding(
//                       //                 padding: EdgeInsets.only(bottom: 3),
//                       //                 child: Text(
//                       //                   "*",
//                       //                   style: TextStyle(color: Colors.red),
//                       //                   textAlign: TextAlign.start,
//                       //                 ),
//                       //               ),
//                       //             ],
//                       //           ),
//                       //
//                       //           const SizedBox(height: 4),
//                       //           kIsWeb
//                       //               ? Row(
//                       //             children: [
//                       //               Expanded(
//                       //                 child: InkWell(
//                       //                   onTap: () async {
//                       //                     var datePicked =
//                       //                     await DatePicker.showSimpleDatePicker(
//                       //                         context,
//                       //                         // initialDate: DateTime(2020),
//                       //                         firstDate: DateTime(1930),
//                       //                         lastDate: DateTime.now().subtract(
//                       //                             const Duration(days: 6574)),
//                       //                         dateFormat: "d/MM/yyyy",
//                       //                         locale: DateTimePickerLocale.en_us,
//                       //                         looping: true,
//                       //                         textColor: Colors.black);
//                       //
//                       //                     setState(() {
//                       //                       collateralIssueDate = DateFormat('dd/MM/yyyy')
//                       //                           .format(datePicked!);
//                       //                       print(collateralIssueDate);
//                       //                     });
//                       //                   },
//                       //                   splashColor: Colors.white,
//                       //                   highlightColor: Colors.white,
//                       //                   child: Container(
//                       //                     padding: const EdgeInsets.symmetric(
//                       //                         vertical: 15, horizontal: 20),
//                       //                     decoration: BoxDecoration(
//                       //                       border: Border.all(
//                       //                         color:
//                       //                         const Color.fromRGBO(0, 0, 235, 0.11),
//                       //                         width: 1.0,
//                       //                       ),
//                       //                       borderRadius: BorderRadius.circular(8.0),
//                       //                     ),
//                       //                     child: Text(
//                       //                       collateralIssueDate,
//                       //                       style: const TextStyle(
//                       //                           overflow: TextOverflow.ellipsis,
//                       //                           color: Colors.black),
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //               ),
//                       //             ],
//                       //           )
//                       //               : TimePickerSpinnerPopUp(
//                       //             barrierColor: Colors.black54,
//                       //             mode: CupertinoDatePickerMode.date,
//                       //             //initTime: DateTime.parse(dob.replaceAll('/', '.')),
//                       //             minTime: DateTime.now()
//                       //                 .subtract(const Duration(days: 25550)),
//                       //             maxTime: DateTime.now().add(const Duration(days: 365)),
//                       //             minuteInterval: 1,
//                       //             padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//                       //             cancelText: 'Cancel',
//                       //             confirmText: 'OK',
//                       //             pressType: PressType.singlePress,
//                       //             //timeFormat: 'dd/MM/yyyy',
//                       //             timeWidgetBuilder: (dateTime) {
//                       //               return Row(
//                       //                 children: [
//                       //                   Expanded(
//                       //                     child: Container(
//                       //                       padding: const EdgeInsets.symmetric(
//                       //                           vertical: 15, horizontal: 20),
//                       //                       decoration: BoxDecoration(
//                       //                         border: Border.all(
//                       //                           color:
//                       //                           const Color.fromRGBO(0, 0, 235, 0.11),
//                       //                           width: 1.0,
//                       //                         ),
//                       //                         borderRadius: BorderRadius.circular(8.0),
//                       //                       ),
//                       //                       child: Text(
//                       //                         collateralIssueDate,
//                       //                         style: const TextStyle(
//                       //                             overflow: TextOverflow.ellipsis,
//                       //                             color: Colors.black),
//                       //                       ),
//                       //                     ),
//                       //                   ),
//                       //                 ],
//                       //               );
//                       //             },
//                       //             onChange: (dateTime) {
//                       //               // Implement your logic with select dateTime
//                       //               setState(() {
//                       //                 collateralIssueDate = DateFormat('dd/MM/yyyy').format(dateTime);
//                       //                 print(collateralIssueDate);
//                       //               });
//                       //             },
//                       //           ),
//                       //         ],
//                       //       ),
//                       //     ),
//                       //     const SizedBox(width: 10,),
//                       //     Expanded(
//                       //       child: Column(
//                       //         mainAxisSize: MainAxisSize.min,
//                       //         crossAxisAlignment: CrossAxisAlignment.end,
//                       //         children: [
//                       //           //first name
//                       //           const Row(
//                       //             mainAxisSize: MainAxisSize.min,
//                       //             children: [
//                       //               Padding(
//                       //                 padding: EdgeInsets.only(left: 8),
//                       //                 child: Text(
//                       //                   "Collateral Verified Date ",
//                       //                   textAlign: TextAlign.start,
//                       //                 ),
//                       //               ),
//                       //               Padding(
//                       //                 padding: EdgeInsets.only(bottom: 3),
//                       //                 child: Text(
//                       //                   "*",
//                       //                   style: TextStyle(color: Colors.red),
//                       //                   textAlign: TextAlign.start,
//                       //                 ),
//                       //               ),
//                       //             ],
//                       //           ),
//                       //
//                       //           const SizedBox(height: 4),
//                       //           kIsWeb
//                       //               ? Row(
//                       //             children: [
//                       //               Expanded(
//                       //                 child: InkWell(
//                       //                   onTap: () async {
//                       //                     var datePicked =
//                       //                     await DatePicker.showSimpleDatePicker(
//                       //                         context,
//                       //                         // initialDate: DateTime(2020),
//                       //                         firstDate: DateTime(1930),
//                       //                         lastDate: DateTime.now().subtract(
//                       //                             const Duration(days: 6574)),
//                       //                         dateFormat: "d/MM/yyyy",
//                       //                         locale: DateTimePickerLocale.en_us,
//                       //                         looping: true,
//                       //                         textColor: Colors.black);
//                       //
//                       //                     setState(() {
//                       //                       collateralVerifiedDate = DateFormat('dd/MM/yyyy')
//                       //                           .format(datePicked!);
//                       //                       print(collateralVerifiedDate);
//                       //                     });
//                       //                   },
//                       //                   splashColor: Colors.white,
//                       //                   highlightColor: Colors.white,
//                       //                   child: Container(
//                       //                     padding: const EdgeInsets.symmetric(
//                       //                         vertical: 15, horizontal: 20),
//                       //                     decoration: BoxDecoration(
//                       //                       border: Border.all(
//                       //                         color:
//                       //                         const Color.fromRGBO(0, 0, 235, 0.11),
//                       //                         width: 1.0,
//                       //                       ),
//                       //                       borderRadius: BorderRadius.circular(8.0),
//                       //                     ),
//                       //                     child: Text(
//                       //                       collateralVerifiedDate,
//                       //                       style: const TextStyle(
//                       //                           overflow: TextOverflow.ellipsis,
//                       //                           color: Colors.black),
//                       //                     ),
//                       //                   ),
//                       //                 ),
//                       //               ),
//                       //             ],
//                       //           )
//                       //               : TimePickerSpinnerPopUp(
//                       //             barrierColor: Colors.black54,
//                       //             mode: CupertinoDatePickerMode.date,
//                       //             //initTime: DateTime.parse(dob.replaceAll('/', '.')),
//                       //             minTime: DateTime.now()
//                       //                 .subtract(const Duration(days: 25550)),
//                       //             maxTime: DateTime.now().add(const Duration(days: 365)),
//                       //             minuteInterval: 1,
//                       //             padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//                       //             cancelText: 'Cancel',
//                       //             confirmText: 'OK',
//                       //             pressType: PressType.singlePress,
//                       //             //timeFormat: 'dd/MM/yyyy',
//                       //             timeWidgetBuilder: (dateTime) {
//                       //               return Row(
//                       //                 children: [
//                       //                   Expanded(
//                       //                     child: Container(
//                       //                       padding: const EdgeInsets.symmetric(
//                       //                           vertical: 15, horizontal: 20),
//                       //                       decoration: BoxDecoration(
//                       //                         border: Border.all(
//                       //                           color:
//                       //                           const Color.fromRGBO(0, 0, 235, 0.11),
//                       //                           width: 1.0,
//                       //                         ),
//                       //                         borderRadius: BorderRadius.circular(8.0),
//                       //                       ),
//                       //                       child: Text(
//                       //                         collateralVerifiedDate,
//                       //                         style: const TextStyle(
//                       //                             overflow: TextOverflow.ellipsis,
//                       //                             color: Colors.black),
//                       //                       ),
//                       //                     ),
//                       //                   ),
//                       //                 ],
//                       //               );
//                       //             },
//                       //             onChange: (dateTime) {
//                       //               // Implement your logic with select dateTime
//                       //               setState(() {
//                       //                 collateralVerifiedDate = DateFormat('dd/MM/yyyy').format(dateTime);
//                       //                 print(collateralVerifiedDate);
//                       //               });
//                       //             },
//                       //           ),
//                       //         ],
//                       //       ),
//                       //     ),
//                       //     // const SizedBox(width: 10),
//                       //     // const Column(
//                       //     //   mainAxisSize: MainAxisSize.min,
//                       //     //   children: [
//                       //     //     //MiddleName
//                       //     //     Row(
//                       //     //       mainAxisSize: MainAxisSize.min,
//                       //     //       children: [
//                       //     //         Padding(
//                       //     //           padding: EdgeInsets.only(left: 8),
//                       //     //           child: Text(
//                       //     //             "Middle Name ",
//                       //     //             textAlign: TextAlign.start,
//                       //     //           ),
//                       //     //         ),
//                       //     //       ],
//                       //     //     ),
//                       //     //
//                       //     //     SizedBox(height: 4),
//                       //     //     // FormBuilderTextField(
//                       // cursorColor: Colors.black,
//                       //     //     //   name: 'middle_name',
//                       //     //     //   controller: mnameCtrl,
//                       //     //     //   textCapitalization: TextCapitalization.sentences,
//                       //     //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                       //     //     //   decoration: buildInputDecoration(
//                       //     //     //     context,
//                       //     //     //     inputLabel: "",
//                       //     //     //     inputHint: '',
//                       //     //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       //     //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                       //     //     //   ),
//                       //     //     //   validator: FormBuilderValidators.compose([]),
//                       //     //     // ),
//                       //     //
//                       //     //   ],
//                       //     // )
//                       //   ],
//                       // ),
//
//                       // Row(
//                       //   children: [
//                       //     Expanded(
//                       //       child: _isLoadingKin
//                       //           ? Center(
//                       //         child: Container(
//                       //           height: 40,
//                       //           width: 40,
//                       //           child: const CircularProgressIndicator(
//                       //             color: Color.fromRGBO(0, 0, 191, 1),
//                       //           ),
//                       //         ),
//                       //       )
//                       //           : CustomFlatButton(
//                       //         onPressed: () async {
//                       //           if (_formKeyKin.currentState != null) {
//                       //             _formKeyKin.currentState!.save();
//                       //             if (_formKeyKin.currentState!.validate()) {
//                       //               setState(() {
//                       //                 _isLoadingKin = true;
//                       //               });
//                       //
//                       //
//                       //               var nextOfKin  = NextOfKin(
//                       //                   firstName: kinFnameCtrl.value.text,
//                       //                   middleName: kinMnameCtrl.value.text,
//                       //                   lastName: kinLnameCtrl.value.text,
//                       //                   relCode: kinRelCodeCtrl.value.text,
//                       //                   phoneNo: kinPhoneCtrl.value.text,
//                       //                   email: kinEmailCtrl.value.text,
//                       //                   addrLine1: kinAddressCtrl.value.text,
//                       //                   addrLine2: "addrLine2",
//                       //                   addrLine3: "addrLine3",
//                       //                   addrLine4: "addrLine4",
//                       //                   countryCode: kinCountyCtrl.value.text,
//                       //                   state: kinCountyCtrl.value.text,
//                       //                   city: kinTownCtrl.value.text,
//                       //                   postCd: "20177");
//                       //
//                       //               setState(() {
//                       //                 choices2.add(nextOfKin);
//                       //                 _isLoadingKin = false;
//                       //               });
//                       //
//                       //               Navigator.of(context)
//                       //                   .pop(); // Close the bottom sheet dialog
//                       //             }
//                       //           }
//                       //         },
//                       //         color: AppTheme.buttonColor,
//                       //         text: "Add Next of Kin",
//                       //       ),
//                       //     ),
//                       //   ],
//                       // ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//       if (userRole.toString().toLowerCase() != "loan officer")
//         Step(
//           state: currentStep > 8 ? StepState.complete : StepState.indexed,
//           isActive: currentStep >= 8,
//           title: const Text("Administrative action"),
//           content: const SafeArea(
//             child: SingleChildScrollView(
//               child: Center(
//                 child: Column(
//                   children: [],
//                 ),
//               ),
//             ),
//           ),
//         ),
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
//
//   void _displaySnackBar(String message) {
//     _showSnackBar(context, message);
//   }
//
//   Future<void> _pickPDF() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//     );
//     if (result != null) {
//       File file = File(result.files.single.path!);
//       var bytes = await file.readAsBytes();
//       fileToBase64String(bytes).then((value) {
//         setState(() {
//           selectedPDF = file;
//           selectedPDFbase64String = value;
//           selectedPDFPath = result.files.single.path!;
//         });
//       });
//     } else {
//       // User canceled the file picker
//     }
//   }
//
//   Future<void> requestPermissions() async {
//     await [Permission.camera, Permission.storage].request();
//     final statusCamera = await Permission.camera.request();
//     final statusStorage = await Permission.storage.request();
//     if (statusCamera.isGranted && statusStorage.isGranted) {
//       // You have the necessary permissions, proceed with your camera and file operations.
//     } else {
//       // Permissions were denied. Handle this case, perhaps by showing a message to the user.
//       // _displaySnackBar("No permissions were granted");
//     }
//   }
//
//   /// Gets image dimensions so we never upscale (minWidth/minHeight are minimum output size).
//   Future<ui.Size?> _getImageDimensions(File file) async {
//     try {
//       final bytes = await file.readAsBytes();
//       final completer = Completer<ui.Size?>();
//       ui.decodeImageFromList(bytes, (ui.Image image) {
//         if (!completer.isCompleted) {
//           completer.complete(
//               ui.Size(image.width.toDouble(), image.height.toDouble()));
//         }
//       });
//       return completer.future;
//     } catch (_) {
//       return null;
//     }
//   }
//
//   /// Compresses image with flutter_image_compress (native). Never upscales; caps at 1024. Returns null on failure or on web.
//   Future<File?> compressFile(File file) async {
//     if (kIsWeb) return null;
//     try {
//       final size = await _getImageDimensions(file);
//       final maxW = size != null ? size.width.toInt().clamp(1, 1024) : 1024;
//       final maxH = size != null ? size.height.toInt().clamp(1, 1024) : 1024;
//
//       final dir = await getTemporaryDirectory();
//       final targetPath =
//           '${dir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';
//       final result = await FlutterImageCompress.compressAndGetFile(
//         file.absolute.path,
//         targetPath,
//         quality: 50,
//         minWidth: maxW,
//         minHeight: maxH,
//       );
//       if (result != null) {
//         print('Input size = ${file.lengthSync()}');
//         print('Output size = ${await result.length()}');
//         return File(result.path);
//       }
//     } catch (e) {
//       print('Image compression failed: $e');
//     }
//     return null;
//   }
//
//   Future<void> _showImageSourceDialog({required String type}) async {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Select Image Source'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: <Widget>[
//               ElevatedButton(
//                 onPressed: () =>
//                     _captureImage(source: ImageSource.gallery, type: type),
//                 child: const Text('Pick from Gallery'),
//               ),
//               ElevatedButton(
//                 onPressed: () =>
//                     _captureImage(type: type, source: ImageSource.camera),
//                 child: const Text('Capture from Camera'),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   void _captureImage(
//       {required String type, required ImageSource source}) async {
//     final XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.camera,
//       imageQuality: 60,
//       maxWidth: 1024,
//       maxHeight: 1024,
//     );
//
//     if (image != null) {
//       var file = File(image.path);
//       final compressedFile = await compressFile(file);
//       final fileToUse = compressedFile ?? file;
//       var bytes = await fileToUse.readAsBytes();
//       fileToBase64String(bytes).then((value) {
//         if (type == "photo") {
//           setState(() {
//             selectedPhotobas64String = value;
//             _capturedPhotoImage = fileToUse;
//           });
//         } else if (type == "id_front") {
//           setState(() {
//             selectedIdFrontImage = value;
//             _capturedIdFrontImage = fileToUse;
//           });
//         } else if (type == "id_back") {
//           setState(() {
//             selectedIdBackImage = value;
//             _capturedIdBackImage = fileToUse;
//           });
//         } else {
//           setState(() {
//             selectedSignaturebase64String = value;
//             _capturedSignatureImage = fileToUse;
//           });
//         }
//         print(value);
//       });
//       // Process and display the captured image
//       // You can show it in a Container or Image widget, save to a file, or send to the server.
//     }
//   }
// }
