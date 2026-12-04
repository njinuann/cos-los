// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'dart:ui' as ui;
//
// import 'package:animated_custom_dropdown/custom_dropdown.dart';
// import 'package:camera/camera.dart';
// import 'package:choice/choice.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:flutter_holo_date_picker/date_picker.dart';
// import 'package:flutter_holo_date_picker/i18n/date_picker_i18n.dart';
// import 'package:flutter_image_compress/flutter_image_compress.dart';
// import 'package:form_builder_validators/form_builder_validators.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:intl/intl.dart';
// import 'package:open_filex/open_filex.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:time_picker_spinner_pop_up/time_picker_spinner_pop_up.dart';
//
// import '../../../core/constants/Constants.dart';
// import '../../../core/encryption/encryption.dart';
// import '../../../core/models/app_customer.dart';
// import '../../../core/models/customer_choices.dart';
// import '../../../core/models/customer_wf_images.dart';
// import '../../../core/models/next_of_kin.dart';
// import '../../../core/themes/app_theme.dart';
// import '../../../core/utils/utils.dart';
// import '../../../helpers/build_input_decoration.dart';
// import '../../../helpers/custom_flat_button.dart';
//
// class CustomerRTOScreen extends StatefulWidget {
//   const CustomerRTOScreen({super.key});
//
//   @override
//   State<CustomerRTOScreen> createState() => _CustomerRTOScreenState();
// }
//
// class _CustomerRTOScreenState extends State<CustomerRTOScreen> {
//   late CameraController _cameraController;
//
//   AppCustomer? currentCustomer;
//   String workflowID = "";
//   final GlobalKey<FormBuilderState> _formKeyStep1 =
//       GlobalKey<FormBuilderState>();
//   final GlobalKey<FormBuilderState> _formKeyStep2 =
//       GlobalKey<FormBuilderState>();
//   final GlobalKey<FormBuilderState> _formKeyStep3 =
//       GlobalKey<FormBuilderState>();
//   final GlobalKey<FormBuilderState> _formKeyStep4 =
//       GlobalKey<FormBuilderState>();
//   final GlobalKey<FormBuilderState> _formKeyStep5 =
//       GlobalKey<FormBuilderState>();
//
//   late List<String>? maritalStatuses = choices?.maritalStatuses;
//   late List<String>? districts = choices?.districts;
//   late String? responseCode = choices?.responseCode;
//   late List<String>? states = choices?.states;
//   late List<String>? countries = choices?.countries;
//   late List<String>? industries = choices?.industries;
//   late List<String>? cities = choices?.cities;
//   late List<String>? documentTypes = choices?.documentTypes;
//   late List<String>? marketingReasons = choices?.marketingReasons;
//   late List<String>? genders = choices?.genders;
//   late List<String>? taxExemptTypes = choices?.taxExemptTypes;
//   final List<String>? nationalities = ["221~KENYAN"];
//   final List<String>? idTypes = ["10~National ID Card"];
//   late List<String>? propertyTypes = choices?.propertyTypes;
//   late List<String>? openingReasons = choices?.openingReasons;
//   late String? operation = choices?.operation;
//   late List<String>? addressTypes = choices?.addressTypes;
//   late List<String>? titles = choices?.titles;
//   late List<String>? relationshipTypes = choices?.relationshipTypes;
//   late List<String>? collateralTypes = choices?.collateralTypes;
//   late List<CollateralTypes>? collaterals = choices?.collaterals;
//   CustomerChoice? choices;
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
//   TextEditingController lnProductCtrl = TextEditingController();
//   TextEditingController cctrlCtrl = TextEditingController();
//   TextEditingController cHomeCtrl = TextEditingController();
//   TextEditingController bAdressCtrl = TextEditingController();
//   TextEditingController bDescriptionCtrl = TextEditingController();
//   String poBox = "";
//   TextEditingController pBoxCtrl = TextEditingController();
//   String idNumber = "";
//   TextEditingController idNoCtrl = TextEditingController();
//   String email = "";
//   TextEditingController emailCtrl = TextEditingController();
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
//   TextEditingController kinFnameCtrl = TextEditingController();
//   TextEditingController kinMnameCtrl = TextEditingController();
//   TextEditingController kinLnameCtrl = TextEditingController();
//   TextEditingController kinRelCodeCtrl = TextEditingController();
//   TextEditingController kinPhoneCtrl = TextEditingController();
//   TextEditingController kinEmailCtrl = TextEditingController();
//   TextEditingController kinAddressCtrl = TextEditingController();
//   TextEditingController kinTownCtrl = TextEditingController();
//   TextEditingController kinCountyCtrl = TextEditingController();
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
//   TextEditingController loanOfficerCtrl = TextEditingController();
//
//   final formKey = GlobalKey<FormBuilderState>();
//   final _formKeyKin = GlobalKey<FormBuilderState>();
//   final _formKeyCollateral = GlobalKey<FormBuilderState>();
//
//   String dob = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   String addressFromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   String idIssueDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   String collateralIssueDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
//   String collateralVerifiedDate =
//       DateFormat('dd/MM/yyyy').format(DateTime.now());
//
//   PlatformFile? selectedPDF;
//   File? selectedPDFFile;
//   String? selectedPDFPath;
//   String? selectedPDFbase64String;
//   String? selectedPDFName;
//   File? _capturedPhotoImage;
//   File? _capturedSignatureImage;
//   File? _capturedIdFrontImage;
//   File? _capturedIdBackImage;
//   String? selectedPhotobase64String;
//   String? selectedSignaturebase64String;
//   String? selectedIdFrontImage;
//   String? selectedIdBackImage;
//
//   /// Images fetched via FCI (Fetch Images) button; used for ID section and Images step.
//   CustomerWFImages? _fetchedImages;
//   bool _fetchingImages = false;
//
//   bool _spouseNameVisible = false;
//
//   var userName;
//
//   List<NextOfKin> choices2 = [];
//
//   String? selectedValue;
//
//   bool _isLoadingKin = false;
//   late Timer _inactivityTimer;
//
//   void _startInactivityTimer() {
//     _inactivityTimer = Timer(const Duration(minutes: 10), () {
//       Navigator.of(context).pushNamedAndRemoveUntil("/login", (route) => false);
//     });
//   }
//
//   void _resetInactivityTimer() {
//     _inactivityTimer.cancel();
//     _startInactivityTimer();
//   }
//
//   void setSelectedValue(String? value) {
//     setState(() => selectedValue = value);
//   }
//
//   Future<void> fetchUser() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       userName = prefs.getString('agent_name') ?? '';
//     });
//   }
//
//   Future<void> requestPermissions() async {
//     await [Permission.manageExternalStorage, Permission.storage].request();
//     final statusStorage = await Permission.storage.request();
//     final statusManageStorage =
//         await Permission.manageExternalStorage.request();
//     if (statusManageStorage.isGranted && statusStorage.isGranted) {
//       // You have the necessary permissions, proceed with your camera and file operations.
//     } else {
//       // Permissions were denied. Handle this case, perhaps by showing a message to the user.
//       // _displaySnackBar("No permissions were granted");
//     }
//   }
//
//   Future<String> _getWFId() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String wfIdFromPrefs = prefs.getString("wf_id") ??
//         ''; // Use an empty string as a default value
//     return wfIdFromPrefs;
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
//     requestPermissions();
//     fetchUser();
//     getCustomerCreateInputChoices().then((value) {
//       setState(() {
//         choices = value;
//       });
//       _getWFId().then((value) {
//         setState(() {
//           workflowID = value;
//         });
//         fetchApprovalListItem(value).then((value) {
//           // print("done rto - ${value?.document}, ${value?.action}");
//
//           pdfFromBase64String(value!.document).then((value) {
//             // print("File path ${value?.path}");
//             setState(() {
//               selectedPDFFile = value;
//             });
//           });
//           setState(() {
//             currentCustomer = value;
//             selectedPDFbase64String = value.document;
//             selectedPDFName =
//                 "User_doc_${currentCustomer!.firstName} ${currentCustomer?.lastName}";
//             // Images are now fetched separately via Fetch Images button (FCI endpoint)
//             fnameCtrl = TextEditingController(text: currentCustomer?.firstName);
//             mnameCtrl =
//                 TextEditingController(text: currentCustomer?.middleName);
//             lnameCtrl = TextEditingController(text: currentCustomer?.lastName);
//             tinCtrl = TextEditingController(text: currentCustomer?.taxIDNumber);
//             sNameCtrl =
//                 TextEditingController(text: currentCustomer?.spouseName);
//             phoneCtrl =
//                 TextEditingController(text: currentCustomer?.mobilePhone);
//             eAddressCtrl =
//                 TextEditingController(text: currentCustomer?.emailAddress);
//             cHomeCtrl =
//                 TextEditingController(text: currentCustomer?.currentHome);
//             bAdressCtrl =
//                 TextEditingController(text: currentCustomer?.businessAddress);
//             bDescriptionCtrl = TextEditingController(
//                 text: currentCustomer?.businessDescription);
//             pBoxCtrl = TextEditingController(text: currentCustomer?.poBox);
//             idNoCtrl = TextEditingController(text: currentCustomer?.nationalID);
//             titlesCtrl = TextEditingController(
//                 text: titles?[titles!.indexOf(currentCustomer!.title)]);
//             genderCtrl = TextEditingController(
//                 text: genders?[genders!.indexOf(currentCustomer!.gender)]);
//
//             mStatusCtrl = TextEditingController(
//                 text: maritalStatuses?[
//                     maritalStatuses!.indexOf(currentCustomer!.maritalStatus)]);
//             if (mStatusCtrl == "M~Married") _spouseNameVisible = true;
//             sNameCtrl =
//                 TextEditingController(text: currentCustomer?.spouseName);
//             pTypesCtrl = TextEditingController(
//                 text: propertyTypes?[
//                     propertyTypes!.indexOf(currentCustomer!.propertyType)]);
//             aTypesCtrl = TextEditingController(
//                 text: addressTypes?[
//                     addressTypes!.indexOf(currentCustomer!.addressType)]);
//             districtCtrl = TextEditingController(
//                 text:
//                     districts?[districts!.indexOf(currentCustomer!.district)]);
//             cityCtrl = TextEditingController(
//                 text: cities?[cities!.indexOf(currentCustomer!.city)]);
//             stateCtrl = TextEditingController(
//                 text: states?[states!.indexOf(currentCustomer!.state)]);
//             idTypesCtrl = TextEditingController(
//                 text: idTypes?[idTypes!.indexOf(currentCustomer!.idType)]);
//             mCampaignCtrl = TextEditingController(
//                 text: marketingReasons?[marketingReasons!
//                     .indexOf(currentCustomer!.marketingReason)]);
//             oReasonCtrl = TextEditingController(
//                 text: openingReasons?[
//                     openingReasons!.indexOf(currentCustomer!.openingReason)]);
//             iSectorCtrl = TextEditingController(
//                 text: industries?[
//                     industries!.indexOf(currentCustomer!.industry)]);
//             tGroupCtrl = TextEditingController(
//                 text: taxExemptTypes?[
//                     taxExemptTypes!.indexOf(currentCustomer!.taxExemptType)]);
//             dTypesCtrl = TextEditingController(
//                 text: documentTypes?[
//                     documentTypes!.indexOf(currentCustomer!.documentType)]);
//             dob = currentCustomer!.dob;
//             lnProductCtrl =
//                 TextEditingController(text: currentCustomer?.microLoanProduct);
//             cctrlCtrl = TextEditingController(
//                 text: currentCustomer?.creditControlLimit);
//
//             // if (currentCustomer != null &&
//             //     currentCustomer!.collaterals.isNotEmpty &&
//             //     collateralTypes != null &&
//             //     currentCustomer!.collaterals[0].collateralTypeCode != null) {
//             //   int indexToUse = 0; // Default index to use if not found
//             //
//             //   if (collateralTypes!.contains(
//             //       currentCustomer!.collaterals[0].collateralTypeCode)) {
//             //     indexToUse = collateralTypes!.indexOf(
//             //         currentCustomer!.collaterals[0].collateralTypeCode!);
//             //     print("Index $indexToUse");
//             //   }
//             //
//             //   collateralTypeCtrl = TextEditingController(
//             //     text: collateralTypes![indexToUse],
//             //   );
//             //   collateralMvalueCtrl = TextEditingController(
//             //       text: currentCustomer!.collaterals[0].marketValue);
//             //   collateralFvalueCtrl = TextEditingController(
//             //       text: currentCustomer!.collaterals[0].forcedValue);
//             //   collateralLpercentageCtrl = TextEditingController(
//             //       text: currentCustomer!.collaterals[0].lendingPercentage);
//             //   collateralAddressCtrl = TextEditingController(
//             //       text: currentCustomer!.collaterals[0].addrLine1);
//             //   collateralTownCtrl = TextEditingController(
//             //       text: cities?[
//             //           cities!.indexOf(currentCustomer!.collaterals[0].city)]);
//             //   collateralCountyCtrl = TextEditingController(
//             //       text: states?[
//             //           states!.indexOf(currentCustomer!.collaterals[0].state)]);
//             //   collateralDistrictCtrl = TextEditingController(
//             //       text: districts?[districts!
//             //           .indexOf(currentCustomer!.collaterals[0].districtCode)]);
//             //
//             //   collateralIssueDate =
//             //       currentCustomer!.collaterals[0].collateralIssueDate;
//             //   collateralVerifiedDate =
//             //       currentCustomer!.collaterals[0].collateralVerifiedDate;
//             // }
//
//             if (currentCustomer?.nextOfKins != null) {
//               var nextOfKinsData = currentCustomer?.nextOfKins ?? [];
//               for (var kin in nextOfKinsData) {
//                 choices2.add(kin);
//               }
//             }
//
//             fetchingChoices = false;
//           });
//         });
//       });
//     });
//     availableCameras().then((cameras) {
//       if (cameras.isNotEmpty) {
//         setState(() {
//           _cameraController =
//               CameraController(cameras[0], ResolutionPreset.medium);
//           _cameraController.initialize().then((_) {
//             if (!mounted) {
//               return;
//             }
//             setState(() {});
//           });
//         });
//       }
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
//                 "RTO Customer",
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
//               systemOverlayStyle: const SystemUiOverlayStyle(
//                 statusBarColor: Colors.white,
//                 statusBarIconBrightness: Brightness.dark,
//               )),
//           body: Theme(
//             data: Theme.of(context).copyWith(
//                 colorScheme:
//                     const ColorScheme.light(primary: AppTheme.buttonColor)),
//             child: fetchingChoices
//                 ? const Center(
//                     child: SizedBox(
//                       height: 30,
//                       width: 30,
//                       child: CircularProgressIndicator(
//                         color: AppTheme.primaryColor,
//                         strokeWidth: 2.0,
//                       ),
//                     ),
//                   )
//                 : Padding(
//                     padding: kIsWeb
//                         ? EdgeInsets.symmetric(
//                             horizontal: MediaQuery.of(context).size.width * 0.13)
//                         : const EdgeInsets.all(0.0),
//                     child: Stepper(
//                       type: StepperType.horizontal,
//                       steps: getSteps(choices),
//                       currentStep: currentStep,
//                       onStepContinue: () async {
//                         final isLastStep =
//                             currentStep == getSteps(choices!).length - 1;
//                         print("Current step $currentStep");
//
//                         FocusScope.of(context).unfocus();
//                         if (currentStep == 0) {
//                           if (_formKeyStep1.currentState!.validate()) {
//                             _formKeyStep1.currentState!.save();
//                             setState(() {
//                               currentStep += 1;
//                             });
//                           } else {
//                             print("invalid data");
//                           }
//                         } else if (currentStep == 1) {
//                           if (_formKeyStep2.currentState!.validate()) {
//                             _formKeyStep2.currentState!.save();
//                             setState(() {
//                               currentStep += 1;
//                             });
//                           } else {
//                             print("invalid data 2");
//                           }
//                         } else if (currentStep == 2) {
//                           if (_formKeyStep3.currentState!.validate()) {
//                             _formKeyStep3.currentState!.save();
//                             final hasIdFront =
//                                 _fetchedImages?.idImageFront.isNotEmpty == true ||
//                                     selectedIdFrontImage != null;
//                             final hasIdBack =
//                                 _fetchedImages?.idImageBack.isNotEmpty == true ||
//                                     selectedIdBackImage != null;
//                             if (hasIdFront) {
//                               if (hasIdBack) {
//                                 setState(() {
//                                   currentStep += 1;
//                                 });
//                               } else {
//                                 _showSnackBar(context,
//                                     "Please select id image back or fetch images");
//                               }
//                             } else {
//                               _showSnackBar(context,
//                                   "Please select id image front or fetch images");
//                             }
//                           } else {
//                             print("invalid data 3");
//                           }
//                         } else if (currentStep == 3) {
//                           if (_formKeyStep4.currentState!.validate()) {
//                             _formKeyStep4.currentState!.save();
//                             setState(() {
//                               currentStep += 1;
//                             });
//                           } else {
//                             print("invalid data 2");
//                           }
//                         } else if (currentStep == 4) {
//                           if (_formKeyStep5.currentState!.validate()) {
//                             _formKeyStep5.currentState!.save();
//                             if (selectedPDFbase64String != null) {
//                               setState(() {
//                                 currentStep += 1;
//                               });
//                             } else {
//                               _showSnackBar(context, "Please select pdf");
//                             }
//                           } else {
//                             print("invalid data 2");
//                           }
//                         } else if (isLastStep) {
//                           final hasPhoto =
//                               _fetchedImages?.photo.isNotEmpty == true ||
//                                   selectedPhotobase64String != null;
//                           final hasSignature =
//                               _fetchedImages?.signature.isNotEmpty == true ||
//                                   selectedSignaturebase64String != null;
//                           if (hasPhoto) {
//                             if (hasSignature) {
//                               final hasIdFront =
//                                   _fetchedImages?.idImageFront.isNotEmpty ==
//                                           true ||
//                                       selectedIdFrontImage != null;
//                               final hasIdBack =
//                                   _fetchedImages?.idImageBack.isNotEmpty ==
//                                           true ||
//                                       selectedIdBackImage != null;
//                               if (_formKeyStep1.currentState!.validate() &&
//                                   _formKeyStep2.currentState!.validate() &&
//                                   _formKeyStep3.currentState!.validate() &&
//                                   _formKeyStep4.currentState!.validate() &&
//                                   _formKeyStep5.currentState!.validate() &&
//                                   hasIdFront &&
//                                   hasIdBack &&
//                                   selectedPDFbase64String != null) {
//                                 print("Completed");
//                                 //send data to backend
//
//                                 showDialog(
//                                   context: context,
//                                   barrierDismissible: false,
//                                   builder: (context) => AlertDialog(
//                                     elevation: 6,
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         horizontal: 45, vertical: 45),
//                                     content: SizedBox(
//                                       width:
//                                           MediaQuery.of(context).size.width * .5,
//                                       child: Column(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           LinearProgressIndicator(
//                                             color: Colors.deepOrange,
//                                             borderRadius:
//                                                 BorderRadius.circular(10),
//                                           ),
//                                           const SizedBox(
//                                             height: 20,
//                                           ),
//                                           const Text(
//                                             "Processing...",
//                                             style: TextStyle(
//                                                 fontStyle: FontStyle.italic),
//                                           ),
//                                           const SizedBox(
//                                             height: 10,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 );
//                                 String? deviceId;
//
//                                 String tranId = DateTime.now()
//                                     .millisecondsSinceEpoch
//                                     .toString();
//                                 if (kIsWeb) {
//                                   deviceId = "UE1A.230829.030";
//                                 } else {
//                                   deviceId = getDeviceIdSync();
//                                 }
//
//                                 String? encryptedId = EICrypt.encrypt(deviceId!);
//                                 print("Encrypted id : $encryptedId");
//                                 var client = http.Client();
//
//                                 try {
//                                   var response = await client
//                                       .post(Uri.parse(Constants.url),
//                                           headers: {
//                                             "Content-Type": "application/json"
//                                           },
//                                           body: jsonEncode({
//                                             Constants.OPERATION:
//                                                 Constants.DO_CUSTOMER_CREATION,
//                                             "ACTION": "SUBMIT",
//                                             "STATUS": "RTO",
//                                             "WORKFLOW_ID": workflowID,
//                                             Constants.USERNAME: userName,
//                                             Constants.TRAN_ID: tranId,
//                                             Constants.DEVICE_ID: encryptedId,
//                                             Constants.CUSTOMER: jsonEncode({
//                                               Constants.USERNAME: userName,
//                                               "ACTION": "SUBMIT",
//                                               "STATUS": "RTO",
//                                               Constants.NATIONALITY:
//                                                   nationalityCtrl.value.text,
//                                               "DOCUMENT": selectedPDFbase64String,
//                                               Constants.MARITAL_STATUS:
//                                                   mStatusCtrl.value.text,
//                                               Constants.DISTRICT_SELECTION: 17,
//                                               Constants.STATE:
//                                                   stateCtrl.value.text,
//                                               Constants.RIGHT_THUMB_TEMPLATE:
//                                                   "NA",
//                                               Constants.SPOUSE_NAME:
//                                                   sNameCtrl.value.text,
//                                               Constants.LAST_NAME:
//                                                   lnameCtrl.value.text,
//                                               Constants.FIRST_DEPOSIT: "0",
//                                               Constants.FIRST_NAME:
//                                                   fnameCtrl.value.text,
//                                               Constants.DISTRICT:
//                                                   districtCtrl.value.text,
//                                               Constants.OPENING_REASON:
//                                                   oReasonCtrl.value.text,
//                                               Constants.TAX_EXEMPT_TYPE_SELECTION:
//                                                   2,
//                                               Constants.NATIONAL_ID:
//                                                   idNoCtrl.value.text,
//                                               Constants.EMAIL_ADDRESS:
//                                                   emailCtrl.value.text,
//                                               Constants.COUNTRY:
//                                                   countryCtrl.value.text,
//                                               Constants.DOB: dob,
//                                               Constants.GENDER:
//                                                   genderCtrl.value.text,
//                                               Constants.MIDDLE_NAME:
//                                                   mnameCtrl.value.text,
//                                               Constants.PROPERTY_TYPE:
//                                                   pTypesCtrl.value.text,
//                                               Constants.INDUSTRY_TYPE_SELECTION:
//                                                   12,
//                                               Constants.CITY_SELECTION: 12,
//                                               Constants.ADDRESS_FROM_DATE:
//                                                   addressFromDate,
//                                               Constants
//                                                   .ID_IMAGE_FRONT: (_fetchedImages
//                                                           ?.idImageFront
//                                                           .isNotEmpty ==
//                                                       true
//                                                   ? _fetchedImages!.idImageFront
//                                                   : selectedIdFrontImage),
//                                               Constants
//                                                   .ID_IMAGE_BACK: (_fetchedImages
//                                                           ?.idImageBack
//                                                           .isNotEmpty ==
//                                                       true
//                                                   ? _fetchedImages!.idImageBack
//                                                   : selectedIdBackImage),
//                                               Constants.TAX_ID_NUMBER:
//                                                   tinCtrl.value.text,
//                                               Constants.PO_BOX:
//                                                   pBoxCtrl.value.text,
//                                               Constants
//                                                   .MARKETING_REASON_SELECTION: 2,
//                                               Constants.INDUSTRY:
//                                                   iSectorCtrl.value.text,
//                                               Constants.NATIONAL_ID_ISSUE_DT: dob,
//                                               Constants.TAX_EXEMPT_TYPE:
//                                                   tGroupCtrl.value.text,
//                                               Constants.LEFT_THUMB_TEMPLATE: "NA",
//                                               Constants.ADDRESS_TYPE:
//                                                   aTypesCtrl.value.text,
//                                               Constants.MARKETING_REASON:
//                                                   mCampaignCtrl.value.text,
//                                               Constants.CURRENT_HOME:
//                                                   cHomeCtrl.value.text,
//                                               Constants.MOBILE_PHONE:
//                                                   phoneCtrl.value.text,
//                                               Constants.STATE_SELECTION: 12,
//                                               Constants.OPENING_REASON_SELECTION:
//                                                   7,
//                                               Constants.CITY: cityCtrl.value.text,
//                                               Constants.TITLE:
//                                                   titlesCtrl.value.text,
//                                               Constants.ADDRESS_TYPE_SELECTION: 1,
//                                               Constants.COUNTRY_SELECTION: 1,
//                                               Constants.PROPERTY_TYPE_SELECTION:
//                                                   4,
//                                               Constants.PHOTO: (_fetchedImages
//                                                           ?.photo.isNotEmpty ==
//                                                       true
//                                                   ? _fetchedImages!.photo
//                                                   : selectedPhotobase64String),
//                                               Constants.SIGNATURE: (_fetchedImages
//                                                           ?.signature
//                                                           .isNotEmpty ==
//                                                       true
//                                                   ? _fetchedImages!.signature
//                                                   : selectedSignaturebase64String),
//                                               Constants.ID_TYPE:
//                                                   idTypesCtrl.value.text,
//                                               Constants.CONTROL_CREDIT_LIMIT:
//                                                   cctrlCtrl.value.text,
//                                               "DOCUMENT_TYPE":
//                                                   dTypesCtrl.value.text,
//                                               "CUSTOM_LOCATION_1":
//                                                   cHomeCtrl.value.text,
//                                               "CUSTOM_LOCATION_2":
//                                                   bAdressCtrl.value.text,
//                                               "CUSTOM_LOCATION_3":
//                                                   bDescriptionCtrl.value.text,
//                                               "MICRO_LOAN_PRODUCT": lnProductCtrl
//                                                   .value.text
//                                                   .split("~")[0],
//                                               Constants.NEXT_OF_KIN:
//                                                   jsonEncode(choices2),
//                                               Constants.COLLATERAL: jsonEncode({
//                                                 "COLLATERAL_TYPE_CODE":
//                                                     collateralTypeCtrl.value.text,
//                                                 "COLLATERAL_DESC": collaterals
//                                                     ?.where((element) =>
//                                                         element.code ==
//                                                         collateralTypeCtrl
//                                                             .value.text)
//                                                     .first
//                                                     .description,
//                                                 "COLLATERAL_REF": tranId,
//                                                 "COLLATERAL_CURRENCY": "KES",
//                                                 "MARKET_VALUE":
//                                                     collateralMvalueCtrl
//                                                         .value.text,
//                                                 "FORCED_VALUE":
//                                                     collateralFvalueCtrl
//                                                         .value.text,
//                                                 "LENDING_PERCENTAGE": "",
//                                                 "ADDR_LINE_1":
//                                                     collateralAddressCtrl
//                                                         .value.text,
//                                                 "CITY":
//                                                     collateralTownCtrl.value.text,
//                                                 "STATE": collateralCountyCtrl
//                                                     .value.text,
//                                                 "COUNTRY_CODE": "221~KENYAN",
//                                                 "DISTRICT_CODE":
//                                                     collateralDistrictCtrl
//                                                         .value.text,
//                                                 "COLLATERAL_ISSUE_DATE":
//                                                     collateralIssueDate,
//                                                 "COLLATERAL_VERIFIED_DATE":
//                                                     collateralVerifiedDate
//                                               }),
//                                               // "LOAN_OFFICER" : loanOfficerCtrl.value.text
//                                               "LOAN_OFFICER": "",
//                                             })
//                                           }))
//                                       .timeout(const Duration(seconds: 155),
//                                           onTimeout: () {
//                                     print("timeout");
//                                     throw Exception(
//                                         "Please check your internet connection");
//                                   });
//
//                                   // print("Response ${response.body}");
//                                   if (response.statusCode != 200) {
//                                     //return false;
//                                     throw Exception(
//                                         "An error occurred while submitting customer information.");
//                                   } else {
//                                     var decodedResponse = jsonDecode(
//                                         utf8.decode(response.bodyBytes)) as Map;
//                                     var responseCode =
//                                         decodedResponse['RESPONSE_CODE']
//                                             as String;
//                                     //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;
//                                     print("Response code : $responseCode");
//                                     Navigator.of(context).pop();
//                                     if (responseCode == Constants.XAPI_APPROVED) {
//                                       print("here");
//                                       showDialog(
//                                         context: context,
//                                         barrierDismissible: false,
//                                         builder: (context) => AlertDialog(
//                                           elevation: 6,
//                                           title: const Text(
//                                             'Success',
//                                             textAlign: TextAlign.center,
//                                           ),
//                                           contentPadding:
//                                               const EdgeInsets.symmetric(
//                                                   horizontal: 45, vertical: 20),
//                                           content: SizedBox(
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .6,
//                                             child: Column(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.center,
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 Text(
//                                                   decodedResponse['RESPONSE_MSG']
//                                                       as String,
//                                                 ),
//                                                 const SizedBox(
//                                                   height: 10,
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           actions: <Widget>[
//                                             Padding(
//                                               padding: const EdgeInsets.only(
//                                                   top: 15.0,
//                                                   bottom: 30,
//                                                   right: 30,
//                                                   left: 30),
//                                               child: CustomFlatButton(
//                                                   onPressed: () {
//                                                     Navigator.of(context).pushNamed(
//                                                         "/list/approve/customer");
//                                                   },
//                                                   color: AppTheme.buttonColor,
//                                                   text: "Continue"),
//                                             )
//                                           ],
//                                         ),
//                                       );
//                                     } else {
//                                       showDialog(
//                                         context: context,
//                                         barrierDismissible: false,
//                                         builder: (context) => AlertDialog(
//                                           elevation: 6,
//                                           title: const Text(
//                                             'Error',
//                                             textAlign: TextAlign.center,
//                                           ),
//                                           contentPadding:
//                                               const EdgeInsets.symmetric(
//                                                   horizontal: 45, vertical: 20),
//                                           content: SizedBox(
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .6,
//                                             child: Column(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.center,
//                                               mainAxisSize: MainAxisSize.min,
//                                               children: [
//                                                 Text(
//                                                   decodedResponse['RESPONSE_MSG']
//                                                       as String,
//                                                 ),
//                                                 const SizedBox(
//                                                   height: 10,
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           actions: <Widget>[
//                                             Padding(
//                                               padding: const EdgeInsets.only(
//                                                   top: 15.0,
//                                                   bottom: 30,
//                                                   right: 30,
//                                                   left: 30),
//                                               child: CustomFlatButton(
//                                                   onPressed: () => {
//                                                         Navigator.of(context)
//                                                             .pop()
//                                                       },
//                                                   color: AppTheme.buttonColor,
//                                                   text: "Retry"),
//                                             )
//                                           ],
//                                         ),
//                                       );
//                                     }
//                                   }
//
//                                   print(response.body.toString());
//                                   //return false;
//                                 } on Exception catch (_, exce) {
//                                   throw Exception(exce);
//                                 } finally {
//                                   client.close();
//                                 }
//                               } else {
//                                 FocusScope.of(context).unfocus();
//
//                                 _showSnackBar(context,
//                                     "Some details have been skipped. Please check all parts and retry.");
//                               }
//                             } else {
//                               _showSnackBar(context,
//                                   "Please capture signature or fetch images");
//                             }
//                           } else {
//                             _showSnackBar(context,
//                                 "Please capture client photo or fetch images");
//                           }
//                         }
//
//                         // else {
//                         //   setState(() {
//                         //     currentStep += 1;
//                         //   });
//                         //   print("Current step $currentStep");
//                         //
//                         //   // Perform validation
//                         //   if (currentStep == 0) {
//                         //     if (fnameCtrl.value.text.isEmpty) {}
//                         //   }
//                         //   // if(currentStep == 0){
//                         //   //    print("fname ${fnameCtrl.value.text}");
//                         //   //    print("mname ${mnameCtrl.value.text}");
//                         //   //    print("title ${ titlesCtrl.value.text}");
//                         //   //    print("city ${ cityCtrl.value.text}");
//                         //   //    print("dob ${dob}");
//                         //   //    print("addressFromDate ${addressFromDate}");
//                         //   //
//                         //   //    //Validate
//                         //
//                         //   // }
//                         //   // else if(currentStep == 1){
//                         //   //   setState(() {
//                         //   //     currentStep += 1;
//                         //   //   });
//                         //   // }
//                         // }
//                       },
//                       onStepTapped: (step) => setState(() => currentStep = step),
//                       onStepCancel: currentStep == 0
//                           ? null
//                           : () => setState(() => currentStep -= 1),
//                       controlsBuilder:
//                           (BuildContext context, ControlsDetails details) {
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 0.0, vertical: 20),
//                           child: Row(
//                             children: <Widget>[
//                               if (details.onStepContinue != null)
//                                 Expanded(
//                                   child: CustomFlatButton(
//                                     onPressed: details.onStepContinue,
//                                     color: AppTheme.buttonColor,
//                                     text: "Next",
//                                     fontSize: 14,
//                                   ),
//                                 ),
//                               if (details.onStepCancel != null)
//                                 const SizedBox(width: 16),
//                               if (details.onStepCancel != null)
//                                 Expanded(
//                                   child: CustomFlatButton(
//                                     onPressed: details.onStepCancel,
//                                     color: Colors.white,
//                                     text: "Back",
//                                     fontSize: 14,
//                                     textColor: AppTheme.buttonColor,
//                                   ),
//                                 ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//           )),
//     );
//   }
//
//   List<Step> getSteps(
//     CustomerChoice? choices,
//   ) {
//     return [
//       Step(
//         state: currentStep > 0 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 0,
//         title: const Text("Basic "),
//         content: SingleChildScrollView(
//           child: FormBuilder(
//             key: _formKeyStep1,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 10),
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Select Title ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 3),
//                       child: Text(
//                         "*",
//                         style: TextStyle(color: Colors.red),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//
//                 CustomDropdown(
//                     hintText: 'Select title',
//                     items: titles,
//                     controller: titlesCtrl,
//                     borderSide: const BorderSide(
//                         color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                     borderRadius: BorderRadius.circular(8.0),
//                     errorText: "Please select title",
//                     selectedStyle:
//                         const TextStyle(fontWeight: FontWeight.normal),
//                     onChanged: (value) {
//                       print('Selected search: $value');
//                       // setState(() {
//                       //   selectedSearchType = value;
//                       // });
//                     }),
//                 const SizedBox(height: 10),
//
//                 //first name
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "First Name ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 3),
//                       child: Text(
//                         "*",
//                         style: TextStyle(color: Colors.red),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//                 FormBuilderTextField(
//                   cursorColor: Colors.black,
//                   name: 'first_name',
//                   controller: fnameCtrl,
//                   textCapitalization: TextCapitalization.words,
//                   autovalidateMode: AutovalidateMode.onUserInteraction,
//                   decoration: buildInputDecoration(
//                     context,
//                     inputLabel: "",
//                     inputHint: '',
//                     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   ),
//                   validator: FormBuilderValidators.compose([
//                     FormBuilderValidators.required(
//                         errorText: "Please enter first name"),
//                     FormBuilderValidators.minLength(3)
//                   ]),
//                 ),
//                 const SizedBox(height: 10),
//                 //MiddleName
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Middle Name ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//                 FormBuilderTextField(
//                   cursorColor: Colors.black,
//                   name: 'middle_name',
//                   controller: mnameCtrl,
//                   textCapitalization: TextCapitalization.sentences,
//                   autovalidateMode: AutovalidateMode.onUserInteraction,
//                   decoration: buildInputDecoration(
//                     context,
//                     inputLabel: "",
//                     inputHint: '',
//                     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   ),
//                   validator: FormBuilderValidators.compose([]),
//                 ),
//
//                 const SizedBox(height: 10),
//                 //Last name
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Last name ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 3),
//                       child: Text(
//                         "*",
//                         style: TextStyle(color: Colors.red),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//                 FormBuilderTextField(
//                   cursorColor: Colors.black,
//                   name: 'last_name',
//                   controller: lnameCtrl,
//                   textCapitalization: TextCapitalization.sentences,
//                   autovalidateMode: AutovalidateMode.onUserInteraction,
//                   decoration: buildInputDecoration(
//                     context,
//                     inputLabel: "",
//                     inputHint: '',
//                     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   ),
//                   validator: FormBuilderValidators.compose([
//                     FormBuilderValidators.required(
//                         errorText: "Please enter last name"),
//                     FormBuilderValidators.minLength(3)
//                   ]),
//                 ),
//
//                 const SizedBox(height: 10),
//                 //DATE OF BIRTH
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Date of Birth ",
//                         style: TextStyle(color: AppTheme.buttonColor),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 1),
//                       child: Text(
//                         "*",
//                         style: TextStyle(color: Colors.red),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(
//                   height: 4,
//                 ),
//                 kIsWeb
//                     ? Row(
//                         children: [
//                           Expanded(
//                             child: InkWell(
//                               onTap: () async {
//                                 var datePicked =
//                                     await DatePicker.showSimpleDatePicker(
//                                         context,
//                                         // initialDate: DateTime(2020),
//                                         firstDate: DateTime(1930),
//                                         lastDate: DateTime.now().subtract(
//                                             const Duration(days: 6574)),
//                                         dateFormat: "d/MM/yyyy",
//                                         locale: DateTimePickerLocale.en_us,
//                                         looping: true,
//                                         textColor: Colors.black);
//
//                                 setState(() {
//                                   dob = DateFormat('dd/MM/yyyy')
//                                       .format(datePicked!);
//                                   print(dob);
//                                 });
//                               },
//                               splashColor: Colors.white,
//                               highlightColor: Colors.white,
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 15, horizontal: 20),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color:
//                                         const Color.fromRGBO(0, 0, 235, 0.11),
//                                     width: 1.0,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8.0),
//                                 ),
//                                 child: Text(
//                                   dob,
//                                   style: const TextStyle(
//                                       overflow: TextOverflow.ellipsis,
//                                       color: Colors.black),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//                     : TimePickerSpinnerPopUp(
//                         barrierColor: Colors.black54,
//                         mode: CupertinoDatePickerMode.date,
//                         //initTime: DateTime.parse(dob.replaceAll('/', '.')),
//                         minTime: DateTime.now()
//                             .subtract(const Duration(days: 25550)),
//                         maxTime: DateTime.now().add(const Duration(days: 365)),
//                         minuteInterval: 1,
//                         padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//                         cancelText: 'Cancel',
//                         confirmText: 'OK',
//                         pressType: PressType.singlePress,
//                         //timeFormat: 'dd/MM/yyyy',
//                         timeWidgetBuilder: (dateTime) {
//                           return Row(
//                             children: [
//                               Expanded(
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 15, horizontal: 20),
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color:
//                                           const Color.fromRGBO(0, 0, 235, 0.11),
//                                       width: 1.0,
//                                     ),
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                   child: Text(
//                                     dob,
//                                     style: const TextStyle(
//                                         overflow: TextOverflow.ellipsis,
//                                         color: Colors.black),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           );
//                         },
//                         onChange: (dateTime) {
//                           // Implement your logic with select dateTime
//                           setState(() {
//                             dob = DateFormat('dd/MM/yyyy').format(dateTime);
//                             print(dob);
//                           });
//                         },
//                       ),
//                 //GENDER dropdown
//                 const SizedBox(height: 10),
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Gender ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 3),
//                       child: Text(
//                         "*",
//                         style: TextStyle(color: Colors.red),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//
//                 CustomDropdown(
//                     hintText: 'Select gender',
//                     items: genders,
//                     controller: genderCtrl,
//                     selectedStyle:
//                         const TextStyle(fontWeight: FontWeight.normal),
//                     borderSide: const BorderSide(
//                         color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                     borderRadius: BorderRadius.circular(8.0),
//                     errorText: "Please select gender",
//                     onChanged: (value) {
//                       print('Selected search: $value');
//                       // setState(() {
//                       //   selectedSearchType = value;
//                       // });
//                     }),
//
//                 const SizedBox(height: 10),
//                 // const Row(
//                 //   children: [
//                 //     Padding(
//                 //       padding: EdgeInsets.only(left: 8),
//                 //       child: Text(
//                 //         "Nationality ",
//                 //         textAlign: TextAlign.start,
//                 //       ),
//                 //     ),
//                 //     Padding(
//                 //       padding: EdgeInsets.only(bottom: 3),
//                 //       child: Text(
//                 //         "*",
//                 //         style: TextStyle(color: Colors.red),
//                 //         textAlign: TextAlign.start,
//                 //       ),
//                 //     ),
//                 //   ],
//                 // ),
//                 //
//                 // const SizedBox(height: 4),
//                 //
//                 // CustomDropdown(
//                 //     hintText: 'Select nationality',
//                 //     items: nationalities,
//                 //     controller: nationalityCtrl,
//                 //     borderSide: const BorderSide(
//                 //         color: Color.fromRGBO(0, 0, 235, 0.11),
//                 //         width: 1.0),
//                 //     borderRadius: BorderRadius.circular(8.0),
//                 //     errorText: "Please select nationality",
//                 //     selectedStyle:
//                 //         const TextStyle(fontWeight: FontWeight.normal),
//                 //     onChanged: (value) {
//                 //       print('Selected search: $value');
//                 //       // setState(() {
//                 //       //   selectedSearchType = value;
//                 //       // });
//                 //     }),
//
//                 // ISSUE DATE
//
//                 //TIN
//                 const SizedBox(height: 10),
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "KRA pin ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//                 FormBuilderTextField(
//                   cursorColor: Colors.black,
//                   name: 'kra_pin',
//                   controller: tinCtrl,
//                   textCapitalization: TextCapitalization.characters,
//                   decoration: buildInputDecoration(
//                     context,
//                     inputLabel: "",
//                     inputHint: '',
//                     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Marital Status ",
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(bottom: 3),
//                       child: Text(
//                         "*",
//                         style: TextStyle(color: Colors.red),
//                         textAlign: TextAlign.start,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 4),
//
//                 CustomDropdown(
//                     hintText: 'Select marital Status',
//                     items: maritalStatuses,
//                     controller: mStatusCtrl,
//                     borderSide: const BorderSide(
//                         color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                     borderRadius: BorderRadius.circular(8.0),
//                     errorText: "Please select marital status",
//                     selectedStyle:
//                         const TextStyle(fontWeight: FontWeight.normal),
//                     onChanged: (value) {
//                       print('Selected search: $value');
//                       setState(() {
//                         if (value == "M~Married") {
//                           _spouseNameVisible = true;
//                         } else {
//                           _spouseNameVisible = false;
//                         }
//                       });
//                     }),
//
//                 const SizedBox(height: 10),
//
//                 _spouseNameVisible
//                     ? Container(
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Row(
//                               children: [
//                                 Padding(
//                                   padding: EdgeInsets.only(left: 8),
//                                   child: Text(
//                                     "Spouse name ",
//                                     textAlign: TextAlign.start,
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.only(bottom: 3),
//                                   child: Text(
//                                     "*",
//                                     style: TextStyle(color: Colors.red),
//                                     textAlign: TextAlign.start,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 4),
//                             FormBuilderTextField(
//                               cursorColor: Colors.black,
//                               name: 'spouse_name',
//                               controller: sNameCtrl,
//                               autovalidateMode:
//                                   AutovalidateMode.onUserInteraction,
//                               decoration: buildInputDecoration(
//                                 context,
//                                 inputLabel: "",
//                                 inputHint: '',
//                                 backgroundColor:
//                                     const Color.fromRGBO(253, 253, 255, 1),
//                                 borderColor:
//                                     const Color.fromRGBO(0, 0, 235, 0.11),
//                               ),
//                               validator: FormBuilderValidators.compose([
//                                 FormBuilderValidators.required(
//                                     errorText: "Please enter spouse name"),
//                                 FormBuilderValidators.minLength(3)
//                               ]),
//                             ),
//                             const SizedBox(height: 10)
//                           ],
//                         ),
//                       )
//                     : Container()
//               ],
//             ),
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 1 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 1,
//         title: const Text("Contact "),
//         content: SingleChildScrollView(
//           child: Center(
//             child: FormBuilder(
//               key: _formKeyStep2,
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
//                       FormBuilderValidators.minLength(12),
//                       FormBuilderValidators.maxLength(12)
//                     ]),
//                   ),
//
//                   const SizedBox(height: 10),
//                   //Email Address
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Email address ",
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
//                     controller: emailCtrl,
//                     textCapitalization: TextCapitalization.words,
//                     autovalidateMode: AutovalidateMode.onUserInteraction,
//                     keyboardType: TextInputType.emailAddress,
//                     decoration: buildInputDecoration(
//                       context,
//                       inputLabel: "",
//                       inputHint: '',
//                       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//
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
//
//                   CustomDropdown.search(
//                       hintText: 'Select property type',
//                       items: propertyTypes,
//                       controller: pTypesCtrl,
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select property type",
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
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
//
//                   CustomDropdown(
//                       hintText: 'Select address type',
//                       items: addressTypes,
//                       controller: aTypesCtrl,
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select address type",
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//
//                   const SizedBox(height: 10),
//                   //Current Home
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Home address ",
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
//                     keyboardType: TextInputType.text,
//                     autovalidateMode: AutovalidateMode.onUserInteraction,
//                     minLines: 4,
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
//                           errorText: "Please enter current home"),
//                     ]),
//                   ),
//                   const SizedBox(height: 10),
//                   //Current Home
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Business address ",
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
//                     name: 'business_home',
//                     controller: bAdressCtrl,
//                     keyboardType: TextInputType.text,
//                     autovalidateMode: AutovalidateMode.onUserInteraction,
//                     minLines: 4,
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
//
//                   const SizedBox(height: 10),
//                   //Current Home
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
//                     name: 'business_description',
//                     controller: bDescriptionCtrl,
//                     keyboardType: TextInputType.text,
//                     autovalidateMode: AutovalidateMode.onUserInteraction,
//                     minLines: 4,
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
//                           errorText: "Please enter business description"),
//                     ]),
//                   ),
//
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
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Village / Estate  ",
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
//
//                   CustomDropdown.search(
//                       excludeSelected: false,
//                       hintText: 'Select village / estate',
//                       items: districts,
//                       controller: districtCtrl,
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select village / estate",
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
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
//
//                   CustomDropdown(
//                       hintText: 'Select town',
//                       items: cities,
//                       controller: cityCtrl,
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select town",
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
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
//
//                   CustomDropdown(
//                       hintText: 'Select county',
//                       items: states,
//                       controller: stateCtrl,
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select county",
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                   const SizedBox(height: 10),
//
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
//                   const SizedBox(
//                     height: 4,
//                   ),
//                   kIsWeb
//                       ? Row(
//                           children: [
//                             Expanded(
//                               child: InkWell(
//                                 onTap: () async {
//                                   var datePicked =
//                                       await DatePicker.showSimpleDatePicker(
//                                           context,
//                                           // initialDate: DateTime(2020),
//                                           firstDate: DateTime(1930),
//                                           lastDate: DateTime.now(),
//                                           dateFormat: "d/MM/yyyy",
//                                           locale: DateTimePickerLocale.en_us,
//                                           looping: true,
//                                           textColor: Colors.black);
//
//                                   setState(() {
//                                     addressFromDate = DateFormat('dd/MM/yyyy')
//                                         .format(datePicked!);
//                                     print(addressFromDate);
//                                   });
//                                 },
//                                 splashColor: Colors.white,
//                                 highlightColor: Colors.white,
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 15, horizontal: 20),
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color:
//                                           const Color.fromRGBO(0, 0, 235, 0.11),
//                                       width: 1.0,
//                                     ),
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                   child: Text(
//                                     addressFromDate,
//                                     style: const TextStyle(
//                                         overflow: TextOverflow.ellipsis,
//                                         color: Colors.black),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         )
//                       : TimePickerSpinnerPopUp(
//                           mode: CupertinoDatePickerMode.date,
//                           initTime: DateTime.now(),
//                           minTime: DateTime.now()
//                               .subtract(const Duration(days: 1000000)),
//                           maxTime:
//                               DateTime.now().add(const Duration(days: 1000000)),
//                           minuteInterval: 1,
//                           padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//                           cancelText: 'Cancel',
//                           confirmText: 'OK',
//                           pressType: PressType.singlePress,
//                           timeFormat: 'dd/MM/yyyy',
//                           // Customize your time widget
//                           timeWidgetBuilder: (dateTime) {
//                             return Row(
//                               children: [
//                                 Expanded(
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         vertical: 15, horizontal: 20),
//                                     decoration: BoxDecoration(
//                                       border: Border.all(
//                                         color: const Color.fromRGBO(
//                                             0, 0, 235, 0.11),
//                                         width: 1.0,
//                                       ),
//                                       borderRadius: BorderRadius.circular(8.0),
//                                     ),
//                                     child: Text(
//                                       addressFromDate,
//                                       style: const TextStyle(
//                                           overflow: TextOverflow.ellipsis,
//                                           color: Colors.black),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             );
//                           },
//                           onChange: (dateTime) {
//                             // Implement your logic with select dateTime
//                             setState(() {
//                               addressFromDate =
//                                   DateFormat('dd/MM/yyyy').format(dateTime);
//                             });
//                           },
//                         ),
//
//                   const SizedBox(height: 20),
//                   //Next of kin
//                   Row(
//                     children: [
//                       const Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Next of kin ",
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       const Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Expanded(
//                         child: Padding(
//                           padding: const EdgeInsets.only(),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   kinFnameCtrl.clear();
//                                   kinMnameCtrl.clear();
//                                   kinLnameCtrl.clear();
//                                   kinRelCodeCtrl.clear();
//                                   kinPhoneCtrl.clear();
//                                   kinEmailCtrl.clear();
//                                   kinAddressCtrl.clear();
//                                   kinCountyCtrl.clear();
//                                   kinTownCtrl.clear();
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
//                                               key: _formKeyKin,
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       Text(
//                                                         "Next of Kin Details",
//                                                         style: Theme.of(context)
//                                                             .textTheme
//                                                             .headlineSmall,
//                                                         textAlign:
//                                                             TextAlign.start,
//                                                       ),
//                                                       InkWell(
//                                                         onTap: () =>
//                                                             Navigator.of(
//                                                                     context)
//                                                                 .pop(),
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(24),
//                                                         child: Container(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .all(8),
//                                                           decoration:
//                                                               BoxDecoration(
//                                                             color: Colors
//                                                                 .grey[200],
//                                                             shape:
//                                                                 BoxShape.circle,
//                                                             boxShadow: [
//                                                               BoxShadow(
//                                                                 color: Colors
//                                                                     .black
//                                                                     .withOpacity(
//                                                                         0.08),
//                                                                 blurRadius: 6,
//                                                                 offset:
//                                                                     const Offset(
//                                                                         0, 2),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                           child: Icon(
//                                                             Icons.close,
//                                                             size: 22,
//                                                             color: Colors
//                                                                 .grey[800],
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
//                                                   CustomDropdown(
//                                                       hintText:
//                                                           'Select relationship type',
//                                                       items: relationshipTypes,
//                                                       controller:
//                                                           kinRelCodeCtrl,
//                                                       borderSide:
//                                                           const BorderSide(
//                                                               color: Color
//                                                                   .fromRGBO(
//                                                                       0,
//                                                                       0,
//                                                                       235,
//                                                                       0.11),
//                                                               width: 1.0),
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               8.0),
//                                                       errorText:
//                                                           "Please select title",
//                                                       selectedStyle:
//                                                           const TextStyle(
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .normal),
//                                                       onChanged: (value) {
//                                                         print(
//                                                             'Selected search: $value');
//                                                         // setState(() {
//                                                         //   selectedSearchType = value;
//                                                         // });
//                                                       }),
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
//                                                     keyboardType:
//                                                         TextInputType.text,
//                                                     maxLength: 35,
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
//                                                                   "Pleasr enter address")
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
//                                                             Container(
//                                                               width: MediaQuery.of(
//                                                                           context)
//                                                                       .size
//                                                                       .width *
//                                                                   .45,
//                                                               child: CustomDropdown
//                                                                   .search(
//                                                                       hintText:
//                                                                           'Select town',
//                                                                       items:
//                                                                           cities,
//                                                                       controller:
//                                                                           kinTownCtrl,
//                                                                       borderSide: const BorderSide(
//                                                                           color: Color.fromRGBO(
//                                                                               0,
//                                                                               0,
//                                                                               235,
//                                                                               0.11),
//                                                                           width:
//                                                                               1.0),
//                                                                       borderRadius:
//                                                                           BorderRadius.circular(
//                                                                               8.0),
//                                                                       errorText:
//                                                                           "Please select city",
//                                                                       selectedStyle: const TextStyle(
//                                                                           fontWeight: FontWeight
//                                                                               .normal),
//                                                                       onChanged:
//                                                                           (value) {
//                                                                         print(
//                                                                             'Selected search: $value');
//
//                                                                         // setState(() {
//                                                                         //   selectedSearchType = value;
//                                                                         // });
//                                                                       }),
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
//                                                             Container(
//                                                               width: MediaQuery.of(
//                                                                           context)
//                                                                       .size
//                                                                       .width *
//                                                                   .45,
//                                                               child: CustomDropdown
//                                                                   .search(
//                                                                       hintText:
//                                                                           'Select county',
//                                                                       items:
//                                                                           states,
//                                                                       controller:
//                                                                           kinCountyCtrl,
//                                                                       borderSide: const BorderSide(
//                                                                           color: Color.fromRGBO(
//                                                                               0,
//                                                                               0,
//                                                                               235,
//                                                                               0.11),
//                                                                           width:
//                                                                               1.0),
//                                                                       borderRadius:
//                                                                           BorderRadius.circular(
//                                                                               8.0),
//                                                                       errorText:
//                                                                           "Please select state",
//                                                                       selectedStyle: const TextStyle(
//                                                                           fontWeight: FontWeight
//                                                                               .normal),
//                                                                       onChanged:
//                                                                           (value) {
//                                                                         print(
//                                                                             'Selected search: $value');
//
//                                                                         // setState(() {
//                                                                         //   selectedSearchType = value;
//                                                                         // });
//                                                                       }),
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
//                                                   const SizedBox(height: 50),
//
//                                                   Row(
//                                                     children: [
//                                                       Expanded(
//                                                         child: _isLoadingKin
//                                                             ? Center(
//                                                                 child:
//                                                                     Container(
//                                                                   height: 40,
//                                                                   width: 40,
//                                                                   child:
//                                                                       const CircularProgressIndicator(
//                                                                     color: Color
//                                                                         .fromRGBO(
//                                                                             0,
//                                                                             0,
//                                                                             191,
//                                                                             1),
//                                                                   ),
//                                                                 ),
//                                                               )
//                                                             : CustomFlatButton(
//                                                                 onPressed:
//                                                                     () async {
//                                                                   if (_formKeyKin
//                                                                           .currentState !=
//                                                                       null) {
//                                                                     _formKeyKin
//                                                                         .currentState!
//                                                                         .save();
//                                                                     if (_formKeyKin
//                                                                         .currentState!
//                                                                         .validate()) {
//                                                                       setState(
//                                                                           () {
//                                                                         _isLoadingKin =
//                                                                             true;
//                                                                       });
//
//                                                                       var nextOfKin = NextOfKin(
//                                                                           firstName: kinFnameCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           middleName: kinMnameCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           lastName: kinLnameCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           relCode: kinRelCodeCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           phoneNo: kinPhoneCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           email: kinEmailCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           addrLine1: kinAddressCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           addrLine2:
//                                                                               "addrLine2",
//                                                                           addrLine3:
//                                                                               "addrLine3",
//                                                                           addrLine4:
//                                                                               "addrLine4",
//                                                                           countryCode:
//                                                                               "221~KENYAN",
//                                                                           state: kinCountyCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           city: kinTownCtrl
//                                                                               .value
//                                                                               .text,
//                                                                           postCd:
//                                                                               "20177");
//
//                                                                       setState(
//                                                                           () {
//                                                                         choices2
//                                                                             .add(nextOfKin);
//                                                                         kinFnameCtrl.text =
//                                                                             "";
//                                                                         kinMnameCtrl.text =
//                                                                             "";
//                                                                         kinLnameCtrl.text =
//                                                                             "";
//                                                                         kinRelCodeCtrl.text =
//                                                                             "";
//                                                                         kinPhoneCtrl.text =
//                                                                             "";
//                                                                         kinEmailCtrl.text =
//                                                                             "";
//                                                                         kinAddressCtrl.text =
//                                                                             "";
//                                                                         kinCountyCtrl.text =
//                                                                             "";
//                                                                         kinTownCtrl.text =
//                                                                             "";
//                                                                         _isLoadingKin =
//                                                                             false;
//                                                                       });
//
//                                                                       Navigator.of(
//                                                                               context)
//                                                                           .pop(); // Close the bottom sheet dialog
//                                                                     }
//                                                                   }
//                                                                 },
//                                                                 color: AppTheme
//                                                                     .buttonColor,
//                                                                 text:
//                                                                     "Add Next of Kin",
//                                                               ),
//                                                       ),
//                                                     ],
//                                                   ),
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
//                                 },
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     border: Border.all(
//                                       color: AppTheme.buttonColor,
//                                       width: 1.0,
//                                     ),
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                   child: const Padding(
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal: 50.0, vertical: 8.0),
//                                     child: Text(
//                                       "Add",
//                                       style: TextStyle(
//                                           color: AppTheme.buttonColor),
//                                       textAlign: TextAlign.end,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//                   choices2.length > 0
//                       ? Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Choice<String>.inline(
//                               clearable: true,
//                               value: ChoiceSingle.value(selectedValue),
//                               onChanged:
//                                   ChoiceSingle.onChanged(setSelectedValue),
//                               itemCount: choices2.length,
//                               errorBuilder: (state) {
//                                 return const Text("Please add next of kin");
//                               },
//                               itemBuilder: (state, i) {
//                                 return ChoiceChip(
//                                   selected:
//                                       state.selected(choices2[i].firstName),
//                                   onSelected: (value) {
//                                     if (true) {
//                                       kinFnameCtrl.text = choices2[i].firstName;
//                                       kinMnameCtrl.text =
//                                           choices2[i].middleName;
//                                       kinLnameCtrl.text = choices2[i].lastName;
//                                       kinRelCodeCtrl.text = choices2[i].relCode;
//                                       kinPhoneCtrl.text = choices2[i].phoneNo;
//                                       kinEmailCtrl.text = choices2[i].email;
//                                       kinAddressCtrl.text =
//                                           choices2[i].addrLine1;
//                                       kinCountyCtrl.text = choices2[i].state;
//                                       kinTownCtrl.text = choices2[i].city;
//                                       showModalBottomSheet(
//                                         isScrollControlled: true,
//                                         isDismissible: false,
//                                         showDragHandle: true,
//                                         enableDrag: false,
//                                         anchorPoint: const Offset(100, 100),
//                                         context: context,
//                                         shape: const RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.only(
//                                             topLeft: Radius.circular(20.0),
//                                             topRight: Radius.circular(20.0),
//                                           ),
//                                         ),
//                                         builder: (BuildContext context) {
//                                           return SingleChildScrollView(
//                                             child: Padding(
//                                               padding: EdgeInsets.only(
//                                                 bottom: MediaQuery.of(context)
//                                                     .viewInsets
//                                                     .bottom,
//                                               ),
//                                               child: Container(
//                                                 padding: kIsWeb
//                                                     ? EdgeInsets.symmetric(
//                                                         horizontal:
//                                                             MediaQuery.of(
//                                                                         context)
//                                                                     .size
//                                                                     .width *
//                                                                 0.05,
//                                                         vertical: 0)
//                                                     : const EdgeInsets.all(
//                                                         20.0),
//                                                 child: FormBuilder(
//                                                   key: _formKeyKin,
//                                                   child: Column(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       const SizedBox(
//                                                         height: 10,
//                                                       ),
//                                                       Row(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           Text(
//                                                             "Next of Kin Details",
//                                                             style: Theme.of(
//                                                                     context)
//                                                                 .textTheme
//                                                                 .headlineSmall,
//                                                             textAlign:
//                                                                 TextAlign.start,
//                                                           ),
//                                                           InkWell(
//                                                             onTap: () =>
//                                                                 Navigator.of(
//                                                                         context)
//                                                                     .pop(),
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         24),
//                                                             child: Container(
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .all(8),
//                                                               decoration:
//                                                                   BoxDecoration(
//                                                                 color: Colors
//                                                                     .grey[200],
//                                                                 shape: BoxShape
//                                                                     .circle,
//                                                                 boxShadow: [
//                                                                   BoxShadow(
//                                                                     color: Colors
//                                                                         .black
//                                                                         .withOpacity(
//                                                                             0.08),
//                                                                     blurRadius:
//                                                                         6,
//                                                                     offset:
//                                                                         const Offset(
//                                                                             0,
//                                                                             2),
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                               child: Icon(
//                                                                 Icons.close,
//                                                                 size: 22,
//                                                                 color: Colors
//                                                                     .grey[800],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                       const SizedBox(
//                                                         height: 30,
//                                                       ),
//                                                       Row(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           Expanded(
//                                                             child: Column(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .start,
//                                                               children: [
//                                                                 //first name
//                                                                 const Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           left:
//                                                                               8),
//                                                                       child:
//                                                                           Text(
//                                                                         "First Name ",
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           bottom:
//                                                                               3),
//                                                                       child:
//                                                                           Text(
//                                                                         "*",
//                                                                         style: TextStyle(
//                                                                             color:
//                                                                                 Colors.red),
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//
//                                                                 const SizedBox(
//                                                                     height: 4),
//                                                                 Container(
//                                                                   width: MediaQuery.of(
//                                                                               context)
//                                                                           .size
//                                                                           .width *
//                                                                       .3,
//                                                                   child:
//                                                                       FormBuilderTextField(
//                                                                     cursorColor:
//                                                                         Colors
//                                                                             .black,
//                                                                     name:
//                                                                         'first_name',
//                                                                     controller:
//                                                                         kinFnameCtrl,
//                                                                     textCapitalization:
//                                                                         TextCapitalization
//                                                                             .words,
//                                                                     autovalidateMode:
//                                                                         AutovalidateMode
//                                                                             .onUserInteraction,
//                                                                     decoration:
//                                                                         buildInputDecoration(
//                                                                       context,
//                                                                       inputLabel:
//                                                                           "",
//                                                                       inputHint:
//                                                                           '',
//                                                                       backgroundColor: const Color
//                                                                           .fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                       borderColor: const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                     ),
//                                                                     validator:
//                                                                         FormBuilderValidators
//                                                                             .compose([
//                                                                       FormBuilderValidators.required(
//                                                                           errorText:
//                                                                               "Please enter first name"),
//                                                                       FormBuilderValidators
//                                                                           .minLength(
//                                                                               3)
//                                                                     ]),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                           Expanded(
//                                                             child: Column(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .center,
//                                                               children: [
//                                                                 //first name
//                                                                 const Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           left:
//                                                                               8),
//                                                                       child:
//                                                                           Text(
//                                                                         "Middle Name ",
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           bottom:
//                                                                               3),
//                                                                       child:
//                                                                           Text(
//                                                                         "*",
//                                                                         style: TextStyle(
//                                                                             color:
//                                                                                 Colors.red),
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//
//                                                                 const SizedBox(
//                                                                     height: 4),
//                                                                 Container(
//                                                                   width: MediaQuery.of(
//                                                                               context)
//                                                                           .size
//                                                                           .width *
//                                                                       .3,
//                                                                   child:
//                                                                       FormBuilderTextField(
//                                                                     cursorColor:
//                                                                         Colors
//                                                                             .black,
//                                                                     name:
//                                                                         'first_name',
//                                                                     controller:
//                                                                         kinMnameCtrl,
//                                                                     textCapitalization:
//                                                                         TextCapitalization
//                                                                             .words,
//                                                                     autovalidateMode:
//                                                                         AutovalidateMode
//                                                                             .onUserInteraction,
//                                                                     decoration:
//                                                                         buildInputDecoration(
//                                                                       context,
//                                                                       inputLabel:
//                                                                           "",
//                                                                       inputHint:
//                                                                           '',
//                                                                       backgroundColor: const Color
//                                                                           .fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                       borderColor: const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                     ),
//                                                                     validator:
//                                                                         FormBuilderValidators
//                                                                             .compose([
//                                                                       FormBuilderValidators.required(
//                                                                           errorText:
//                                                                               "Please enter first name"),
//                                                                       FormBuilderValidators
//                                                                           .minLength(
//                                                                               3)
//                                                                     ]),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                           Expanded(
//                                                             child: Column(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .end,
//                                                               children: [
//                                                                 //first name
//                                                                 const Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           left:
//                                                                               8),
//                                                                       child:
//                                                                           Text(
//                                                                         "Last Name ",
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           bottom:
//                                                                               3),
//                                                                       child:
//                                                                           Text(
//                                                                         "*",
//                                                                         style: TextStyle(
//                                                                             color:
//                                                                                 Colors.red),
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//
//                                                                 const SizedBox(
//                                                                     height: 4),
//                                                                 Container(
//                                                                   width: MediaQuery.of(
//                                                                               context)
//                                                                           .size
//                                                                           .width *
//                                                                       .3,
//                                                                   child:
//                                                                       FormBuilderTextField(
//                                                                     cursorColor:
//                                                                         Colors
//                                                                             .black,
//                                                                     name:
//                                                                         'first_name',
//                                                                     controller:
//                                                                         kinLnameCtrl,
//                                                                     textCapitalization:
//                                                                         TextCapitalization
//                                                                             .words,
//                                                                     autovalidateMode:
//                                                                         AutovalidateMode
//                                                                             .onUserInteraction,
//                                                                     decoration:
//                                                                         buildInputDecoration(
//                                                                       context,
//                                                                       inputLabel:
//                                                                           "",
//                                                                       inputHint:
//                                                                           '',
//                                                                       backgroundColor: const Color
//                                                                           .fromRGBO(
//                                                                           253,
//                                                                           253,
//                                                                           255,
//                                                                           1),
//                                                                       borderColor: const Color
//                                                                           .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                     ),
//                                                                     validator:
//                                                                         FormBuilderValidators
//                                                                             .compose([
//                                                                       FormBuilderValidators.required(
//                                                                           errorText:
//                                                                               "Please enter first name"),
//                                                                       FormBuilderValidators
//                                                                           .minLength(
//                                                                               3)
//                                                                     ]),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                           // const SizedBox(width: 10),
//                                                           // const Column(
//                                                           //   mainAxisSize: MainAxisSize.min,
//                                                           //   children: [
//                                                           //     //MiddleName
//                                                           //     Row(
//                                                           //       mainAxisSize: MainAxisSize.min,
//                                                           //       children: [
//                                                           //         Padding(
//                                                           //           padding: EdgeInsets.only(left: 8),
//                                                           //           child: Text(
//                                                           //             "Middle Name ",
//                                                           //             textAlign: TextAlign.start,
//                                                           //           ),
//                                                           //         ),
//                                                           //       ],
//                                                           //     ),
//                                                           //
//                                                           //     SizedBox(height: 4),
//                                                           //     // FormBuilderTextField(
//                                                           // cursorColor: Colors.black,
//                                                           //     //   name: 'middle_name',
//                                                           //     //   controller: mnameCtrl,
//                                                           //     //   textCapitalization: TextCapitalization.sentences,
//                                                           //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                                                           //     //   decoration: buildInputDecoration(
//                                                           //     //     context,
//                                                           //     //     inputLabel: "",
//                                                           //     //     inputHint: '',
//                                                           //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                                                           //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                                                           //     //   ),
//                                                           //     //   validator: FormBuilderValidators.compose([]),
//                                                           //     // ),
//                                                           //
//                                                           //   ],
//                                                           // )
//                                                         ],
//                                                       ),
//
//                                                       const SizedBox(
//                                                           height: 10),
//
//                                                       //Relationship
//                                                       const Row(
//                                                         children: [
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     left: 8),
//                                                             child: Text(
//                                                               "Relationship ",
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     bottom: 3),
//                                                             child: Text(
//                                                               "*",
//                                                               style: TextStyle(
//                                                                   color: Colors
//                                                                       .red),
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//
//                                                       const SizedBox(height: 4),
//                                                       CustomDropdown(
//                                                           hintText:
//                                                               'Select relationship type',
//                                                           items:
//                                                               relationshipTypes,
//                                                           controller:
//                                                               kinRelCodeCtrl,
//                                                           borderSide:
//                                                               const BorderSide(
//                                                                   color: Color
//                                                                       .fromRGBO(
//                                                                           0,
//                                                                           0,
//                                                                           235,
//                                                                           0.11),
//                                                                   width: 1.0),
//                                                           borderRadius:
//                                                               BorderRadius.circular(
//                                                                   8.0),
//                                                           errorText:
//                                                               "Please select title",
//                                                           selectedStyle:
//                                                               const TextStyle(
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .normal),
//                                                           onChanged: (value) {
//                                                             print(
//                                                                 'Selected search: $value');
//                                                             // setState(() {
//                                                             //   selectedSearchType = value;
//                                                             // });
//                                                           }),
//
//                                                       const SizedBox(
//                                                           height: 10),
//
//                                                       //Phone number
//                                                       const Row(
//                                                         children: [
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     left: 8),
//                                                             child: Text(
//                                                               "Phone number ",
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     bottom: 3),
//                                                             child: Text(
//                                                               "*",
//                                                               style: TextStyle(
//                                                                   color: Colors
//                                                                       .red),
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//
//                                                       const SizedBox(height: 4),
//                                                       FormBuilderTextField(
//                                                         cursorColor:
//                                                             Colors.black,
//                                                         name: 'first_name',
//                                                         controller:
//                                                             kinPhoneCtrl,
//                                                         keyboardType:
//                                                             TextInputType.phone,
//                                                         autovalidateMode:
//                                                             AutovalidateMode
//                                                                 .onUserInteraction,
//                                                         decoration:
//                                                             buildInputDecoration(
//                                                                 context,
//                                                                 inputLabel: "",
//                                                                 inputHint: '',
//                                                                 backgroundColor:
//                                                                     const Color.fromRGBO(
//                                                                         253,
//                                                                         253,
//                                                                         255,
//                                                                         1),
//                                                                 borderColor:
//                                                                     const Color
//                                                                         .fromRGBO(
//                                                                         0,
//                                                                         0,
//                                                                         235,
//                                                                         0.11),
//                                                                 prefixText:
//                                                                     '254'),
//                                                         validator:
//                                                             FormBuilderValidators
//                                                                 .compose([
//                                                           FormBuilderValidators
//                                                               .required(
//                                                                   errorText:
//                                                                       "Please enter phone number"),
//                                                           FormBuilderValidators
//                                                               .minLength(9),
//                                                           FormBuilderValidators
//                                                               .maxLength(9)
//                                                         ]),
//                                                       ),
//
//                                                       const SizedBox(
//                                                           height: 10),
//                                                       //Email Address
//                                                       const Row(
//                                                         children: [
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     left: 8),
//                                                             child: Text(
//                                                               "Email address ",
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//
//                                                       const SizedBox(height: 4),
//                                                       FormBuilderTextField(
//                                                         cursorColor:
//                                                             Colors.black,
//                                                         name: 'first_name',
//                                                         controller:
//                                                             kinEmailCtrl,
//                                                         textCapitalization:
//                                                             TextCapitalization
//                                                                 .words,
//                                                         autovalidateMode:
//                                                             AutovalidateMode
//                                                                 .onUserInteraction,
//                                                         keyboardType:
//                                                             TextInputType
//                                                                 .emailAddress,
//                                                         decoration:
//                                                             buildInputDecoration(
//                                                           context,
//                                                           inputLabel: "",
//                                                           inputHint: '',
//                                                           backgroundColor:
//                                                               const Color
//                                                                   .fromRGBO(253,
//                                                                   253, 255, 1),
//                                                           borderColor:
//                                                               const Color
//                                                                   .fromRGBO(0,
//                                                                   0, 235, 0.11),
//                                                         ),
//                                                         validator:
//                                                             FormBuilderValidators
//                                                                 .compose([
//                                                           FormBuilderValidators
//                                                               .email(
//                                                                   errorText:
//                                                                       "Invalid email format")
//                                                         ]),
//                                                       ),
//                                                       const SizedBox(
//                                                           height: 10),
//
//                                                       // Address
//                                                       const Row(
//                                                         children: [
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     left: 8),
//                                                             child: Text(
//                                                               "Address ",
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                           Padding(
//                                                             padding:
//                                                                 EdgeInsets.only(
//                                                                     bottom: 3),
//                                                             child: Text(
//                                                               "*",
//                                                               style: TextStyle(
//                                                                   color: Colors
//                                                                       .red),
//                                                               textAlign:
//                                                                   TextAlign
//                                                                       .start,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//
//                                                       const SizedBox(height: 4),
//                                                       FormBuilderTextField(
//                                                         cursorColor:
//                                                             Colors.black,
//                                                         name: 'first_name',
//                                                         controller:
//                                                             kinAddressCtrl,
//                                                         textCapitalization:
//                                                             TextCapitalization
//                                                                 .words,
//                                                         autovalidateMode:
//                                                             AutovalidateMode
//                                                                 .onUserInteraction,
//                                                         keyboardType:
//                                                             TextInputType.text,
//                                                         maxLength: 35,
//                                                         decoration:
//                                                             buildInputDecoration(
//                                                           context,
//                                                           inputLabel: "",
//                                                           inputHint: '',
//                                                           backgroundColor:
//                                                               const Color
//                                                                   .fromRGBO(253,
//                                                                   253, 255, 1),
//                                                           borderColor:
//                                                               const Color
//                                                                   .fromRGBO(0,
//                                                                   0, 235, 0.11),
//                                                         ),
//                                                         validator:
//                                                             FormBuilderValidators
//                                                                 .compose([
//                                                           FormBuilderValidators
//                                                               .required(
//                                                                   errorText:
//                                                                       "Please enter address")
//                                                         ]),
//                                                       ),
//                                                       const SizedBox(
//                                                           height: 10),
//
//                                                       Row(
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                         children: [
//                                                           Expanded(
//                                                             child: Column(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .start,
//                                                               children: [
//                                                                 //first name
//                                                                 const Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           left:
//                                                                               8),
//                                                                       child:
//                                                                           Text(
//                                                                         "Town ",
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           bottom:
//                                                                               3),
//                                                                       child:
//                                                                           Text(
//                                                                         "*",
//                                                                         style: TextStyle(
//                                                                             color:
//                                                                                 Colors.red),
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//
//                                                                 const SizedBox(
//                                                                     height: 4),
//                                                                 Container(
//                                                                   width: MediaQuery.of(
//                                                                               context)
//                                                                           .size
//                                                                           .width *
//                                                                       .45,
//                                                                   child: CustomDropdown.search(
//                                                                       hintText: 'Select town',
//                                                                       items: cities,
//                                                                       controller: kinTownCtrl,
//                                                                       borderSide: const BorderSide(color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                                                                       borderRadius: BorderRadius.circular(8.0),
//                                                                       errorText: "Please select city",
//                                                                       selectedStyle: const TextStyle(fontWeight: FontWeight.normal),
//                                                                       onChanged: (value) {
//                                                                         print(
//                                                                             'Selected search: $value');
//
//                                                                         // setState(() {
//                                                                         //   selectedSearchType = value;
//                                                                         // });
//                                                                       }),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                           Expanded(
//                                                             child: Column(
//                                                               mainAxisSize:
//                                                                   MainAxisSize
//                                                                       .min,
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .end,
//                                                               children: [
//                                                                 //first name
//                                                                 const Row(
//                                                                   mainAxisSize:
//                                                                       MainAxisSize
//                                                                           .min,
//                                                                   children: [
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           left:
//                                                                               8),
//                                                                       child:
//                                                                           Text(
//                                                                         "County ",
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                     Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           bottom:
//                                                                               3),
//                                                                       child:
//                                                                           Text(
//                                                                         "*",
//                                                                         style: TextStyle(
//                                                                             color:
//                                                                                 Colors.red),
//                                                                         textAlign:
//                                                                             TextAlign.start,
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//
//                                                                 const SizedBox(
//                                                                     height: 4),
//                                                                 Container(
//                                                                   width: MediaQuery.of(
//                                                                               context)
//                                                                           .size
//                                                                           .width *
//                                                                       .45,
//                                                                   child: CustomDropdown.search(
//                                                                       hintText: 'Select county',
//                                                                       items: states,
//                                                                       controller: kinCountyCtrl,
//                                                                       borderSide: const BorderSide(color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                                                                       borderRadius: BorderRadius.circular(8.0),
//                                                                       errorText: "Please select state",
//                                                                       selectedStyle: const TextStyle(fontWeight: FontWeight.normal),
//                                                                       onChanged: (value) {
//                                                                         print(
//                                                                             'Selected search: $value');
//
//                                                                         // setState(() {
//                                                                         //   selectedSearchType = value;
//                                                                         // });
//                                                                       }),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                           // const SizedBox(width: 10),
//                                                           // const Column(
//                                                           //   mainAxisSize: MainAxisSize.min,
//                                                           //   children: [
//                                                           //     //MiddleName
//                                                           //     Row(
//                                                           //       mainAxisSize: MainAxisSize.min,
//                                                           //       children: [
//                                                           //         Padding(
//                                                           //           padding: EdgeInsets.only(left: 8),
//                                                           //           child: Text(
//                                                           //             "Middle Name ",
//                                                           //             textAlign: TextAlign.start,
//                                                           //           ),
//                                                           //         ),
//                                                           //       ],
//                                                           //     ),
//                                                           //
//                                                           //     SizedBox(height: 4),
//                                                           //     // FormBuilderTextField(
//                                                           // cursorColor: Colors.black,
//                                                           //     //   name: 'middle_name',
//                                                           //     //   controller: mnameCtrl,
//                                                           //     //   textCapitalization: TextCapitalization.sentences,
//                                                           //     //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                                                           //     //   decoration: buildInputDecoration(
//                                                           //     //     context,
//                                                           //     //     inputLabel: "",
//                                                           //     //     inputHint: '',
//                                                           //     //     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                                                           //     //     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                                                           //     //   ),
//                                                           //     //   validator: FormBuilderValidators.compose([]),
//                                                           //     // ),
//                                                           //
//                                                           //   ],
//                                                           // )
//                                                         ],
//                                                       ),
//
//                                                       const SizedBox(
//                                                           height: 50),
//
//                                                       Row(
//                                                         children: [
//                                                           Expanded(
//                                                             child:
//                                                                 CustomFlatButton(
//                                                               color: AppTheme
//                                                                   .lightBackgroundColor,
//                                                               textColor: AppTheme
//                                                                   .errorColor,
//                                                               onPressed: () {
//                                                                 setState(() {
//                                                                   choices2
//                                                                       .removeAt(
//                                                                           i);
//                                                                   kinFnameCtrl
//                                                                       .text = "";
//                                                                   kinMnameCtrl
//                                                                       .text = "";
//                                                                   kinLnameCtrl
//                                                                       .text = "";
//                                                                   kinRelCodeCtrl
//                                                                       .text = "";
//                                                                   kinPhoneCtrl
//                                                                       .text = "";
//                                                                   kinEmailCtrl
//                                                                       .text = "";
//                                                                   kinAddressCtrl
//                                                                       .text = "";
//                                                                   kinCountyCtrl
//                                                                       .text = "";
//                                                                   kinTownCtrl
//                                                                       .text = "";
//                                                                   _isLoadingKin =
//                                                                       false;
//                                                                 });
//                                                                 Navigator.of(
//                                                                         context)
//                                                                     .pop();
//
//                                                                 ;
//                                                               },
//                                                               text: "Delete",
//                                                             ),
//                                                           ),
//                                                           // Expanded(
//                                                           //   child: Padding(
//                                                           //     padding:
//                                                           //     const EdgeInsets
//                                                           //         .only(),
//                                                           //     child: Row(
//                                                           //       mainAxisAlignment:
//                                                           //       MainAxisAlignment
//                                                           //           .end,
//                                                           //       children: [
//                                                           //         CustomFlatButton(
//                                                           //           color: Colors.transparent,
//                                                           //             textColor: Colors.red,
//                                                           //             onPressed: () {
//                                                           //               setState(
//                                                           //                       () {
//                                                           //                     choices2
//                                                           //                         .removeAt(i);
//                                                           //                     kinFnameCtrl.text =
//                                                           //                     "";
//                                                           //                     kinMnameCtrl.text =
//                                                           //                     "";
//                                                           //                     kinLnameCtrl.text =
//                                                           //                     "";
//                                                           //                     kinRelCodeCtrl.text =
//                                                           //                     "";
//                                                           //                     kinPhoneCtrl.text =
//                                                           //                     "";
//                                                           //                     kinEmailCtrl.text =
//                                                           //                     "";
//                                                           //                     kinAddressCtrl.text =
//                                                           //                     "";
//                                                           //                     kinCountyCtrl.text =
//                                                           //                     "";
//                                                           //                     kinTownCtrl.text =
//                                                           //                     "";
//                                                           //                     _isLoadingKin =
//                                                           //                     false;
//                                                           //                   });
//                                                           //               Navigator.of(
//                                                           //                   context)
//                                                           //                   .pop();
//                                                           //
//                                                           //               ;
//                                                           //             },
//                                                           //             text: "Delete",
//                                                           //         ),
//                                                           //         // InkWell(
//                                                           //         //   onTap: () {
//                                                           //         //     setState(
//                                                           //         //             () {
//                                                           //         //           choices2
//                                                           //         //               .removeAt(i);
//                                                           //         //           kinFnameCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinMnameCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinLnameCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinRelCodeCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinPhoneCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinEmailCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinAddressCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinCountyCtrl.text =
//                                                           //         //           "";
//                                                           //         //           kinTownCtrl.text =
//                                                           //         //           "";
//                                                           //         //           _isLoadingKin =
//                                                           //         //           false;
//                                                           //         //         });
//                                                           //         //     Navigator.of(
//                                                           //         //         context)
//                                                           //         //         .pop();
//                                                           //         //
//                                                           //         //     ;
//                                                           //         //   },
//                                                           //         //   child:
//                                                           //         //   Container(
//                                                           //         //     decoration:
//                                                           //         //     BoxDecoration(
//                                                           //         //       border:
//                                                           //         //       Border.all(
//                                                           //         //         color:
//                                                           //         //         Colors.red,
//                                                           //         //         width:
//                                                           //         //         1.0,
//                                                           //         //       ),
//                                                           //         //       borderRadius:
//                                                           //         //       BorderRadius.circular(8.0),
//                                                           //         //     ),
//                                                           //         //     child:
//                                                           //         //     const Padding(
//                                                           //         //       padding: EdgeInsets.symmetric(
//                                                           //         //           horizontal:
//                                                           //         //           50.0,
//                                                           //         //           vertical:
//                                                           //         //           8.0),
//                                                           //         //       child:
//                                                           //         //       Text(
//                                                           //         //         "Delete",
//                                                           //         //         style:
//                                                           //         //         TextStyle(color: Colors.red),
//                                                           //         //         textAlign:
//                                                           //         //         TextAlign.end,
//                                                           //         //       ),
//                                                           //         //     ),
//                                                           //         //   ),
//                                                           //         // ),
//                                                           //       ],
//                                                           //     ),
//                                                           //   ),
//                                                           // ),
//                                                           const SizedBox(
//                                                               width: 20),
//                                                           Expanded(
//                                                             child: _isLoadingKin
//                                                                 ? Center(
//                                                                     child:
//                                                                         Container(
//                                                                       height:
//                                                                           40,
//                                                                       width: 40,
//                                                                       child:
//                                                                           const CircularProgressIndicator(
//                                                                         color: Color.fromRGBO(
//                                                                             0,
//                                                                             0,
//                                                                             191,
//                                                                             1),
//                                                                       ),
//                                                                     ),
//                                                                   )
//                                                                 : CustomFlatButton(
//                                                                     onPressed:
//                                                                         () async {
//                                                                       if (_formKeyKin
//                                                                               .currentState !=
//                                                                           null) {
//                                                                         _formKeyKin
//                                                                             .currentState!
//                                                                             .save();
//                                                                         if (_formKeyKin
//                                                                             .currentState!
//                                                                             .validate()) {
//                                                                           setState(
//                                                                               () {
//                                                                             _isLoadingKin =
//                                                                                 true;
//                                                                           });
//
//                                                                           setState(
//                                                                               () {
//                                                                             choices2[i].firstName =
//                                                                                 kinFnameCtrl.value.text;
//                                                                             choices2[i].middleName =
//                                                                                 kinMnameCtrl.value.text;
//                                                                             choices2[i].lastName =
//                                                                                 kinLnameCtrl.value.text;
//                                                                             choices2[i].relCode =
//                                                                                 kinRelCodeCtrl.value.text;
//                                                                             choices2[i].phoneNo =
//                                                                                 kinPhoneCtrl.value.text;
//                                                                             choices2[i].email =
//                                                                                 kinEmailCtrl.value.text;
//                                                                             choices2[i].addrLine1 =
//                                                                                 kinAddressCtrl.value.text;
//                                                                             choices2[i].state =
//                                                                                 kinCountyCtrl.value.text;
//                                                                             choices2[i].city =
//                                                                                 kinTownCtrl.value.text;
//
//                                                                             kinFnameCtrl.text =
//                                                                                 "";
//                                                                             kinMnameCtrl.text =
//                                                                                 "";
//                                                                             kinLnameCtrl.text =
//                                                                                 "";
//                                                                             kinRelCodeCtrl.text =
//                                                                                 "";
//                                                                             kinPhoneCtrl.text =
//                                                                                 "";
//                                                                             kinEmailCtrl.text =
//                                                                                 "";
//                                                                             kinAddressCtrl.text =
//                                                                                 "";
//                                                                             kinCountyCtrl.text =
//                                                                                 "";
//                                                                             kinTownCtrl.text =
//                                                                                 "";
//                                                                             _isLoadingKin =
//                                                                                 false;
//                                                                           });
//
//                                                                           Navigator.of(context)
//                                                                               .pop(); // Close the bottom sheet dialog
//                                                                         } else {
//                                                                           print(
//                                                                               "invalid");
//                                                                         }
//                                                                       } else {
//                                                                         print(
//                                                                             "Null");
//                                                                       }
//                                                                     },
//                                                                     color: AppTheme
//                                                                         .buttonColor,
//                                                                     text:
//                                                                         "Update next of kin",
//                                                                   ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                       const SizedBox(
//                                                         height: 70,
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       );
//                                     }
//                                   },
//                                   label: Text(
//                                       "${choices2[i].firstName} ${choices2[i].middleName}"),
//                                   shape: const RoundedRectangleBorder(
//                                       side:
//                                           BorderSide(color: Color(0xFF2A8068)),
//                                       borderRadius:
//                                           BorderRadius.all(Radius.circular(4))),
//                                 );
//                               },
//                               listBuilder: ChoiceList.createScrollable(
//                                 spacing: 10,
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 0,
//                                   vertical: 15,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         )
//                       : ListTile(
//                           title:
//                               const Text("No next of kin has been added yet"),
//                           visualDensity:
//                               const VisualDensity(horizontal: -4, vertical: -4),
//                           dense: false,
//                           contentPadding: const EdgeInsets.symmetric(
//                               vertical: 3, horizontal: 10),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                             side: const BorderSide(
//                               color: Color.fromRGBO(0, 0, 235, 0.11),
//                             ),
//                           ),
//                         ),
//
//                   // FormBuilderTextField(
//                   //   cursorColor: Colors.black,
//                   //   name: 'first_name',
//                   //   controller: phoneCtrl,
//                   //   keyboardType: TextInputType.phone,
//                   //   autovalidateMode: AutovalidateMode.onUserInteraction,
//                   //   decoration: buildInputDecoration(context,
//                   //       inputLabel: "",
//                   //       inputHint: '',
//                   //       backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   //       borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   //       prefixText: '254'),
//                   //   validator: FormBuilderValidators.compose([
//                   //     FormBuilderValidators.required(
//                   //         errorText: "Please enter phone number"),
//                   //     FormBuilderValidators.minLength(9),
//                   //     FormBuilderValidators.maxLength(9)
//                   //   ]),
//                   // ),
//
//                   const SizedBox(height: 10),
//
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
//         content: FormBuilder(
//           key: _formKeyStep3,
//           child: Column(
//             mainAxisSize: MainAxisSize.max,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const SizedBox(height: 10),
//               // address type
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "ID type ",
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
//
//               CustomDropdown(
//                   hintText: 'Select id type',
//                   items: idTypes,
//                   controller: idTypesCtrl,
//                   selectedStyle: const TextStyle(fontWeight: FontWeight.normal),
//                   borderSide: const BorderSide(
//                       color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                   borderRadius: BorderRadius.circular(8.0),
//                   errorText: "Please select id type",
//                   onChanged: (value) {
//                     print('Selected search: $value');
//                     // setState(() {
//                     //   selectedSearchType = value;
//                     // });
//                   }),
//               const SizedBox(height: 10),
//               //NATIONAL ID NO
//               const SizedBox(height: 10),
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "ID number ",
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
//                 name: 'id_no',
//                 controller: idNoCtrl,
//                 keyboardType: TextInputType.number,
//                 autovalidateMode: AutovalidateMode.onUserInteraction,
//                 decoration: buildInputDecoration(
//                   context,
//                   inputLabel: "",
//                   inputHint: '',
//                   backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                   borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                 ),
//                 validator: FormBuilderValidators.compose([
//                   FormBuilderValidators.required(
//                       errorText: "Please enter id number"),
//                   FormBuilderValidators.minLength(7),
//                   FormBuilderValidators.maxLength(8)
//                 ]),
//               ),
//
//               const SizedBox(height: 10),
//
//               // Fetch Images button - triggers FCI endpoint to load ID front, ID back, passport, signature
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 16.0),
//                 child: Material(
//                   elevation: 2,
//                   shadowColor: Colors.black26,
//                   borderRadius: BorderRadius.circular(12),
//                   child: InkWell(
//                     onTap: _fetchingImages || workflowID.isEmpty
//                         ? null
//                         : _fetchImages,
//                     borderRadius: BorderRadius.circular(12),
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 24, vertical: 14),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         color: _fetchingImages || workflowID.isEmpty
//                             ? AppTheme.buttonColor.withOpacity(0.5)
//                             : AppTheme.buttonColor,
//                         border: Border.all(
//                           color: AppTheme.buttonColor,
//                           width: 1.5,
//                         ),
//                       ),
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           if (_fetchingImages)
//                             const SizedBox(
//                               width: 20,
//                               height: 20,
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2,
//                                 valueColor:
//                                     AlwaysStoppedAnimation<Color>(Colors.white),
//                               ),
//                             )
//                           else
//                             const Icon(Icons.cloud_download_rounded,
//                                 color: Colors.white, size: 18),
//                           const SizedBox(width: 10),
//                           Text(
//                             _fetchingImages
//                                 ? 'Fetching images...'
//                                 : 'Fetch Images',
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               //ID IMAGES
//
//               Row(
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       requestPermissions();
//                       _showImageSourceDialog(type: "id_front");
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         // image: const DecorationImage(image: AssetImage("assets/images/image_placeholder.png"), scale: .7),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(10)),
//                         border: Border.all(
//                           color: const Color.fromRGBO(219, 219, 219, 1),
//                           width: 2.0,
//                         ),
//                       ),
//                       width: kIsWeb
//                           ? MediaQuery.of(context).size.width * .34
//                           : MediaQuery.of(context).size.width * .45,
//                       height: kIsWeb
//                           ? MediaQuery.of(context).size.width * .40
//                           : MediaQuery.of(context).size.width * .45,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           (_fetchedImages?.idImageFront.isNotEmpty == true ||
//                                   selectedIdFrontImage != null)
//                               ? kIsWeb
//                                   ? Padding(
//                                       padding: const EdgeInsets.all(40.0),
//                                       child: Image.memory(
//                                         base64Decode((_fetchedImages
//                                                     ?.idImageFront.isNotEmpty ==
//                                                 true
//                                             ? _fetchedImages!.idImageFront
//                                             : selectedIdFrontImage)!),
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                                 .30,
//                                         height:
//                                             MediaQuery.of(context).size.width *
//                                                 .20,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     )
//                                   : _capturedIdFrontImage != null
//                                       ? InkWell(
//                                           onTap: () {
//                                             OpenFilex.open(
//                                                 _capturedIdFrontImage?.path);
//                                           },
//                                           child: Image.file(
//                                             _capturedIdFrontImage!,
//                                             width: kIsWeb
//                                                 ? MediaQuery.of(context)
//                                                         .size
//                                                         .width *
//                                                     .185
//                                                 : MediaQuery.of(context)
//                                                         .size
//                                                         .width *
//                                                     .375,
//                                             height: kIsWeb
//                                                 ? MediaQuery.of(context)
//                                                         .size
//                                                         .width *
//                                                     .165
//                                                 : MediaQuery.of(context)
//                                                         .size
//                                                         .width *
//                                                     .30,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         )
//                                       : Image(
//                                           image: const AssetImage(
//                                               "assets/images/image_placeholder.png"),
//                                           height: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .20,
//                                         )
//                               : Image(
//                                   image: const AssetImage(
//                                       "assets/images/image_placeholder.png"),
//                                   height:
//                                       MediaQuery.of(context).size.width * .20,
//                                 ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                                 right: 20, left: 20, bottom: 20),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: ElevatedButton(
//                                     onPressed: () {
//                                       requestPermissions();
//                                       _showImageSourceDialog(type: 'id_front');
//                                     },
//                                     child: const Text('Capture id front'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 10,
//                   ),
//                   InkWell(
//                     onTap: () {
//                       requestPermissions();
//                       _showImageSourceDialog(type: 'id_back');
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         //image: const DecorationImage(image: AssetImage("assets/images/signature_placeholder.png")),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(10)),
//                         border: Border.all(
//                           color: const Color.fromRGBO(219, 219, 219, 1),
//                           width: 2.0,
//                         ),
//                       ),
//                       width: kIsWeb
//                           ? MediaQuery.of(context).size.width * .34
//                           : MediaQuery.of(context).size.width * .45,
//                       height: kIsWeb
//                           ? MediaQuery.of(context).size.width * .40
//                           : MediaQuery.of(context).size.width * .45,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           (_fetchedImages?.idImageBack.isNotEmpty == true ||
//                                   selectedIdBackImage != null)
//                               ? kIsWeb
//                                   ? Padding(
//                                       padding: const EdgeInsets.all(20.0),
//                                       child: Image.memory(
//                                         base64Decode((_fetchedImages
//                                                     ?.idImageBack.isNotEmpty ==
//                                                 true
//                                             ? _fetchedImages!.idImageBack
//                                             : selectedIdBackImage)!),
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                                 .30,
//                                         height:
//                                             MediaQuery.of(context).size.width *
//                                                 .20,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     )
//                                   : _capturedIdBackImage != null
//                                       ? InkWell(
//                                           onTap: () {
//                                             OpenFile.open(
//                                                 _capturedIdBackImage?.path);
//                                           },
//                                           child: Image.file(
//                                             _capturedIdBackImage!,
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .375,
//                                             height: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .30,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         )
//                                       : Image(
//                                           image: const AssetImage(
//                                               "assets/images/image_placeholder.png"),
//                                           height: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .20,
//                                         )
//                               :
//                               // Signature
//
//                               Image(
//                                   image: const AssetImage(
//                                       "assets/images/image_placeholder.png"),
//                                   height:
//                                       MediaQuery.of(context).size.width * .20,
//                                 ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                                 right: 20, left: 20, bottom: 20),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: ElevatedButton(
//                                     onPressed: () {
//                                       requestPermissions();
//                                       _showImageSourceDialog(type: 'id_back');
//                                     },
//                                     child: const Text('Capture id back'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               //ID ISSUE DATE
//               const Row(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(left: 8),
//                     child: Text(
//                       "Issue Date ",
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
//               const SizedBox(
//                 height: 4,
//               ),
//               kIsWeb
//                   ? Row(
//                       children: [
//                         Expanded(
//                           child: InkWell(
//                             onTap: () async {
//                               var datePicked =
//                                   await DatePicker.showSimpleDatePicker(context,
//                                       // initialDate: DateTime(2020),
//                                       firstDate: DateTime(1930),
//                                       lastDate: DateTime.now()
//                                           .subtract(const Duration(days: 6574)),
//                                       dateFormat: "d/MM/yyyy",
//                                       locale: DateTimePickerLocale.en_us,
//                                       looping: true,
//                                       textColor: Colors.black);
//
//                               setState(() {
//                                 idIssueDate = DateFormat('dd/MM/yyyy')
//                                     .format(datePicked!);
//                                 print(idIssueDate);
//                               });
//                             },
//                             splashColor: Colors.white,
//                             highlightColor: Colors.white,
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(
//                                   vertical: 15, horizontal: 20),
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: const Color.fromRGBO(0, 0, 235, 0.11),
//                                   width: 1.0,
//                                 ),
//                                 borderRadius: BorderRadius.circular(8.0),
//                               ),
//                               child: Text(
//                                 idIssueDate,
//                                 style: const TextStyle(
//                                     overflow: TextOverflow.ellipsis,
//                                     color: Colors.black),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     )
//                   : TimePickerSpinnerPopUp(
//                       barrierColor: Colors.black54,
//                       mode: CupertinoDatePickerMode.date,
//                       //initTime: DateTime.parse(dob.replaceAll('/', '.')),
//                       minTime:
//                           DateTime.now().subtract(const Duration(days: 25550)),
//                       maxTime: DateTime.now().add(const Duration(days: 365)),
//                       minuteInterval: 1,
//                       padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
//                       cancelText: 'Cancel',
//                       confirmText: 'OK',
//                       pressType: PressType.singlePress,
//                       //timeFormat: 'dd/MM/yyyy',
//                       timeWidgetBuilder: (dateTime) {
//                         return Row(
//                           children: [
//                             Expanded(
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     vertical: 15, horizontal: 20),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color:
//                                         const Color.fromRGBO(0, 0, 235, 0.11),
//                                     width: 1.0,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8.0),
//                                 ),
//                                 child: Text(
//                                   idIssueDate,
//                                   style: const TextStyle(
//                                       overflow: TextOverflow.ellipsis,
//                                       color: Colors.black),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       },
//                       onChange: (dateTime) {
//                         // Implement your logic with select dateTime
//                         setState(() {
//                           idIssueDate =
//                               DateFormat('dd/MM/yyyy').format(dateTime);
//                           print(idIssueDate);
//                         });
//                       },
//                     ),
//
//               const SizedBox(height: 10),
//               Row(
//                 children: [
//                   InkWell(
//                     onTap: () {
//                       requestPermissions();
//                       _showImageSourceDialog(type: "photo");
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         // image: const DecorationImage(image: AssetImage("assets/images/image_placeholder.png"), scale: .7),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(10)),
//                         border: Border.all(
//                           color: const Color.fromRGBO(219, 219, 219, 1),
//                           width: 2.0,
//                         ),
//                       ),
//                       width: kIsWeb
//                           ? MediaQuery.of(context).size.width * .34
//                           : MediaQuery.of(context).size.width * .45,
//                       height: kIsWeb
//                           ? MediaQuery.of(context).size.width * .30
//                           : MediaQuery.of(context).size.width * .35,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           (_fetchedImages?.photo.isNotEmpty == true ||
//                                   selectedPhotobase64String != null)
//                               ? kIsWeb
//                                   ? Padding(
//                                       padding: const EdgeInsets.all(20.0),
//                                       child: Image.memory(
//                                         base64Decode(
//                                             (_fetchedImages?.photo.isNotEmpty ==
//                                                     true
//                                                 ? _fetchedImages!.photo
//                                                 : selectedPhotobase64String)!),
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                                 .30,
//                                         height:
//                                             MediaQuery.of(context).size.width *
//                                                 .20,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     )
//                                   : _capturedPhotoImage != null
//                                       ? InkWell(
//                                           onTap: () {
//                                             OpenFile.open(
//                                                 _capturedPhotoImage?.path);
//                                           },
//                                           child: Image.file(
//                                             _capturedPhotoImage!,
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .375,
//                                             height: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .20,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         )
//                                       : Image(
//                                           image: const AssetImage(
//                                               "assets/images/image_placeholder.png"),
//                                           height: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .20,
//                                         )
//                               :
//                               // Signature
//
//                               Image(
//                                   image: const AssetImage(
//                                       "assets/images/image_placeholder.png"),
//                                   height:
//                                       MediaQuery.of(context).size.width * .20,
//                                 ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                                 right: 20, left: 20, bottom: 20),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: ElevatedButton(
//                                     onPressed: () {
//                                       requestPermissions();
//                                       _showImageSourceDialog(type: 'photo');
//                                     },
//                                     child: const Text('Capture passport image'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 10,
//                   ),
//                   InkWell(
//                     onTap: () {
//                       requestPermissions();
//                       _showImageSourceDialog(type: 'signature');
//                     },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         //image: const DecorationImage(image: AssetImage("assets/images/signature_placeholder.png")),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(10)),
//                         border: Border.all(
//                           color: const Color.fromRGBO(219, 219, 219, 1),
//                           width: 2.0,
//                         ),
//                       ),
//                       width: kIsWeb
//                           ? MediaQuery.of(context).size.width * .34
//                           : MediaQuery.of(context).size.width * .45,
//                       height: kIsWeb
//                           ? MediaQuery.of(context).size.width * .30
//                           : MediaQuery.of(context).size.width * .35,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           (_fetchedImages?.signature.isNotEmpty == true ||
//                                   selectedSignaturebase64String != null)
//                               ? kIsWeb
//                                   ? Padding(
//                                       padding: const EdgeInsets.all(20.0),
//                                       child: Image.memory(
//                                         base64Decode((_fetchedImages
//                                                     ?.signature.isNotEmpty ==
//                                                 true
//                                             ? _fetchedImages!.signature
//                                             : selectedSignaturebase64String)!),
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                                 .30,
//                                         height:
//                                             MediaQuery.of(context).size.width *
//                                                 .20,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     )
//                                   : _capturedSignatureImage != null
//                                       ? InkWell(
//                                           onTap: () {
//                                             OpenFile.open(
//                                                 _capturedSignatureImage?.path);
//                                           },
//                                           child: Image.file(
//                                             _capturedSignatureImage!,
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .375,
//                                             height: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 .20,
//                                             fit: BoxFit.cover,
//                                           ),
//                                         )
//                                       : Image(
//                                           image: const AssetImage(
//                                               "assets/images/image_placeholder.png"),
//                                           height: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               .20,
//                                         )
//                               :
//                               // Signature
//
//                               Image(
//                                   image: const AssetImage(
//                                       "assets/images/signature_placeholder.png"),
//                                   height:
//                                       MediaQuery.of(context).size.width * .20,
//                                 ),
//                           Padding(
//                             padding: const EdgeInsets.only(
//                                 right: 20, left: 20, bottom: 20),
//                             child: Row(
//                               children: [
//                                 Expanded(
//                                   child: ElevatedButton(
//                                     onPressed: () {
//                                       requestPermissions();
//                                       _showImageSourceDialog(type: 'signature');
//                                     },
//                                     child: const Text('Capture signature'),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 10),
//             ],
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 3 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 3,
//         title: const Text("Acquisition "),
//         content: SingleChildScrollView(
//           child: Center(
//             child: FormBuilder(
//               key: _formKeyStep4,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const SizedBox(height: 10),
// //market campaign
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
//
//                   CustomDropdown(
//                       hintText: 'Select market campaign',
//                       items: marketingReasons,
//                       controller: mCampaignCtrl,
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select marketing campaign",
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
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
//
//                   CustomDropdown(
//                       hintText: 'Select opening reason',
//                       items: openingReasons,
//                       controller: oReasonCtrl,
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select opening reason",
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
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
//
//                   CustomDropdown.search(
//                       hintText: 'Select industry sector',
//                       items: industries,
//                       controller: iSectorCtrl,
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select id type",
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                   const SizedBox(height: 10),
// // TAx group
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
//
//                   CustomDropdown(
//                       hintText: 'Select tax group',
//                       items: taxExemptTypes,
//                       controller: tGroupCtrl,
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select tax group",
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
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
//                         errorText: "Loan Limit must not exceed 30,000",
//                       ),
//                     ]),
//                   ),
//                   SizedBox(height: MediaQuery.of(context).size.height * .35),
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
//         content: SingleChildScrollView(
//           child: Center(
//             child: FormBuilder(
//               key: _formKeyStep5,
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
//                   CustomDropdown(
//                       hintText: 'Select document type',
//                       items: documentTypes,
//                       controller: dTypesCtrl,
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       borderSide: const BorderSide(
//                           color: Color.fromRGBO(0, 0, 235, 0.11), width: 1.0),
//                       borderRadius: BorderRadius.circular(8.0),
//                       errorText: "Please select document type",
//                       onChanged: (value) {
//                         print('Selected search: $value');
//
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   if (selectedPDFbase64String != null)
//                     InkWell(
//                       onTap: kIsWeb
//                           ? () {
//                               //   import 'dart:html' as html;
//                               // final anchor = html.AnchorElement(
//                               //     href: "data:application/octet-stream;charset=utf-16le;base64,$selectedPDFbase64String!")
//                               //   ..setAttribute("download", "${selectedPDFName}")
//                               //   ..click();
//                               downloadBase64AsPDF(selectedPDFbase64String!,
//                                   selectedPDFName ?? "document");
//                             }
//                           : () => OpenFile.open(selectedPDFFile?.path)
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
//                             "Name: ${kIsWeb ? selectedPDFName : selectedPDFFile?.path.split('/').last}"),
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
//                   const SizedBox(height: 4),
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(bottom: 3),
//                         child: Text(
//                           "*",
//                           style: TextStyle(color: Colors.red),
//                           textAlign: TextAlign.start,
//                         ),
//                       ),
//                       Padding(
//                         padding: EdgeInsets.only(left: 8, right: 8),
//                         child: Text(
//                           "Please select a pdf document only",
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
//                   Row(
//                     children: [
//                       Expanded(
//                         child: CustomFlatButton(
//                           onPressed: () async {
//                             _pickPDF();
//                           },
//                           color: AppTheme.buttonColor,
//                           text: "Select pdf",
//                           fontSize: 14,
//                           // icon:isloading?Container(
//                           //   height: 20,
//                           //   width:20,
//                           //   child: const CircularProgressIndicator(
//                           //     color: Colors.white,
//                           //     strokeWidth: 3.0,
//                           //   ),
//                           // ):Container()
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: MediaQuery.of(context).size.height * .5,
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//       Step(
//         state: currentStep > 5 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 5,
//         title: const Text("Collateral"),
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
//                   key: _formKeyCollateral,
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
//                       CustomDropdown.search(
//                           hintText: 'Select collateral type',
//                           items: collateralTypes,
//                           controller: collateralTypeCtrl,
//                           borderSide: const BorderSide(
//                               color: Color.fromRGBO(0, 0, 235, 0.11),
//                               width: 1.0),
//                           borderRadius: BorderRadius.circular(8.0),
//                           errorText: "Please select collateral type",
//                           selectedStyle:
//                               const TextStyle(fontWeight: FontWeight.normal),
//                           onChanged: (value) {
//                             print(
//                                 'Selected collateral desc: ${collaterals?.where((element) => element.code == collateralTypeCtrl.value.text).first.description}');
//
//                             // setState(() {
//                             //   selectedSearchType = value;
//                             // });
//                           }),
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
//                                 Container(
//                                   width:
//                                       MediaQuery.of(context).size.width * .28,
//                                   child: FormBuilderTextField(
//                                     cursorColor: Colors.black,
//                                     name: 'market_value',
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
//                           Expanded(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.center,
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
//                                 Container(
//                                   width:
//                                       MediaQuery.of(context).size.width * .28,
//                                   child: FormBuilderTextField(
//                                     cursorColor: Colors.black,
//                                     name: 'forced_value',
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
//                           // Expanded(
//                           //   child: Column(
//                           //     mainAxisSize: MainAxisSize.min,
//                           //     crossAxisAlignment: CrossAxisAlignment.end,
//                           //     children: [
//                           //       //first name
//                           //       const Row(
//                           //         mainAxisSize: MainAxisSize.min,
//                           //         children: [
//                           //           Padding(
//                           //             padding: EdgeInsets.only(left: 8),
//                           //             child: Text(
//                           //               "Lending Percentage(%) ",
//                           //               textAlign: TextAlign.start,
//                           //             ),
//                           //           ),
//                           //           Padding(
//                           //             padding: EdgeInsets.only(bottom: 3),
//                           //             child: Text(
//                           //               "*",
//                           //               style: TextStyle(color: Colors.red),
//                           //               textAlign: TextAlign.start,
//                           //             ),
//                           //           ),
//                           //         ],
//                           //       ),
//                           //
//                           //       const SizedBox(height: 4),
//                           //       Container(
//                           //         width: MediaQuery.of(context).size.width * .28,
//                           //         child: FormBuilderTextField(
//                           // cursorColor: Colors.black,
//                           //           name: 'lending_percentage',
//                           //
//                           //           controller: collateralLpercentageCtrl,
//                           //           keyboardType: TextInputType.number,
//                           //           autovalidateMode: AutovalidateMode.onUserInteraction,
//                           //           decoration: buildInputDecoration(
//                           //             context,
//                           //             inputLabel: "",
//                           //             inputHint: '',
//                           //             backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                           //             borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                           //           ),
//                           //           validator: FormBuilderValidators.compose([
//                           //             FormBuilderValidators.required(
//                           //                 errorText: "Please enter lending percentage"),
//                           //           ]),
//                           //         ),
//                           //       ),
//                           //     ],
//                           //   ),
//                           // ),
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
//                         minLines: 4,
//                         maxLines: 4,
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
//                                 Container(
//                                   width:
//                                       MediaQuery.of(context).size.width * .44,
//                                   child: CustomDropdown.search(
//                                       hintText: 'Select town',
//                                       items: cities,
//                                       controller: collateralTownCtrl,
//                                       borderSide: const BorderSide(
//                                           color:
//                                               Color.fromRGBO(0, 0, 235, 0.11),
//                                           width: 1.0),
//                                       borderRadius: BorderRadius.circular(8.0),
//                                       errorText: "Please select city",
//                                       selectedStyle: const TextStyle(
//                                           fontWeight: FontWeight.normal),
//                                       onChanged: (value) {
//                                         print('Selected search: $value');
//
//                                         // setState(() {
//                                         //   selectedSearchType = value;
//                                         // });
//                                       }),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 10,
//                           ),
//                           Expanded(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 //first name
//                                 const Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(left: 8),
//                                       child: Text(
//                                         "County ",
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
//                                 Container(
//                                   width:
//                                       MediaQuery.of(context).size.width * .44,
//                                   child: CustomDropdown.search(
//                                       hintText: 'Select county',
//                                       items: states,
//                                       controller: collateralCountyCtrl,
//                                       borderSide: const BorderSide(
//                                           color:
//                                               Color.fromRGBO(0, 0, 235, 0.11),
//                                           width: 1.0),
//                                       borderRadius: BorderRadius.circular(8.0),
//                                       errorText: "Please select county",
//                                       selectedStyle: const TextStyle(
//                                           fontWeight: FontWeight.normal),
//                                       onChanged: (value) {
//                                         print('Selected search: $value');
//
//                                         // setState(() {
//                                         //   selectedSearchType = value;
//                                         // });
//                                       }),
//                                 ),
//                               ],
//                             ),
//                           ),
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
//                               "District ",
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
//                       CustomDropdown.search(
//                           hintText: 'Select district',
//                           items: districts,
//                           controller: collateralDistrictCtrl,
//                           borderSide: const BorderSide(
//                               color: Color.fromRGBO(0, 0, 235, 0.11),
//                               width: 1.0),
//                           borderRadius: BorderRadius.circular(8.0),
//                           errorText: "Please select district",
//                           selectedStyle:
//                               const TextStyle(fontWeight: FontWeight.normal),
//                           onChanged: (value) {
//                             print('Selected search: $value');
//
//                             // setState(() {
//                             //   selectedSearchType = value;
//                             // });
//                           }),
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
//                                         "Collateral Issue Date ",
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
//                                 kIsWeb
//                                     ? Row(
//                                         children: [
//                                           Expanded(
//                                             child: InkWell(
//                                               onTap: () async {
//                                                 var datePicked = await DatePicker
//                                                     .showSimpleDatePicker(
//                                                         context,
//                                                         // initialDate: DateTime(2020),
//                                                         firstDate:
//                                                             DateTime(1930),
//                                                         lastDate: DateTime.now()
//                                                             .subtract(
//                                                                 const Duration(
//                                                                     days:
//                                                                         6574)),
//                                                         dateFormat: "d/MM/yyyy",
//                                                         locale:
//                                                             DateTimePickerLocale
//                                                                 .en_us,
//                                                         looping: true,
//                                                         textColor:
//                                                             Colors.black);
//
//                                                 setState(() {
//                                                   collateralIssueDate =
//                                                       DateFormat('dd/MM/yyyy')
//                                                           .format(datePicked!);
//                                                   print(collateralIssueDate);
//                                                 });
//                                               },
//                                               splashColor: Colors.white,
//                                               highlightColor: Colors.white,
//                                               child: Container(
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         vertical: 15,
//                                                         horizontal: 20),
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                     color: const Color.fromRGBO(
//                                                         0, 0, 235, 0.11),
//                                                     width: 1.0,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           8.0),
//                                                 ),
//                                                 child: Text(
//                                                   collateralIssueDate,
//                                                   style: const TextStyle(
//                                                       overflow:
//                                                           TextOverflow.ellipsis,
//                                                       color: Colors.black),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       )
//                                     : TimePickerSpinnerPopUp(
//                                         barrierColor: Colors.black54,
//                                         mode: CupertinoDatePickerMode.date,
//                                         //initTime: DateTime.parse(dob.replaceAll('/', '.')),
//                                         minTime: DateTime.now(),
//                                         maxTime: DateTime.now()
//                                             .add(const Duration(days: 365)),
//                                         minuteInterval: 1,
//                                         padding: const EdgeInsets.fromLTRB(
//                                             12, 10, 12, 10),
//                                         cancelText: 'Cancel',
//                                         confirmText: 'OK',
//                                         pressType: PressType.singlePress,
//                                         //timeFormat: 'dd/MM/yyyy',
//                                         timeWidgetBuilder: (dateTime) {
//                                           return Row(
//                                             children: [
//                                               Expanded(
//                                                 child: Container(
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       vertical: 15,
//                                                       horizontal: 20),
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(
//                                                       color:
//                                                           const Color.fromRGBO(
//                                                               0, 0, 235, 0.11),
//                                                       width: 1.0,
//                                                     ),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             8.0),
//                                                   ),
//                                                   child: Text(
//                                                     collateralIssueDate,
//                                                     style: const TextStyle(
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                         color: Colors.black),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           );
//                                         },
//                                         onChange: (dateTime) {
//                                           // Implement your logic with select dateTime
//                                           setState(() {
//                                             collateralIssueDate =
//                                                 DateFormat('dd/MM/yyyy')
//                                                     .format(dateTime);
//                                             print(collateralIssueDate);
//                                           });
//                                         },
//                                       ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 10,
//                           ),
//                           Expanded(
//                             child: Column(
//                               mainAxisSize: MainAxisSize.min,
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 //first name
//                                 const Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.only(left: 8),
//                                       child: Text(
//                                         "Collateral Verified Date ",
//                                         textAlign: TextAlign.start,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//
//                                 const SizedBox(height: 4),
//                                 kIsWeb
//                                     ? Row(
//                                         children: [
//                                           Expanded(
//                                             child: InkWell(
//                                               onTap: () async {
//                                                 var datePicked = await DatePicker
//                                                     .showSimpleDatePicker(
//                                                         context,
//                                                         // initialDate: DateTime(2020),
//                                                         firstDate:
//                                                             DateTime(1930),
//                                                         lastDate:
//                                                             DateTime.now(),
//                                                         dateFormat: "d/MM/yyyy",
//                                                         locale:
//                                                             DateTimePickerLocale
//                                                                 .en_us,
//                                                         looping: true,
//                                                         textColor:
//                                                             Colors.black);
//
//                                                 setState(() {
//                                                   collateralVerifiedDate =
//                                                       DateFormat('dd/MM/yyyy')
//                                                           .format(datePicked!);
//                                                   print(collateralVerifiedDate);
//                                                 });
//                                               },
//                                               splashColor: Colors.white,
//                                               highlightColor: Colors.white,
//                                               child: Container(
//                                                 padding:
//                                                     const EdgeInsets.symmetric(
//                                                         vertical: 15,
//                                                         horizontal: 20),
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                     color: const Color.fromRGBO(
//                                                         0, 0, 235, 0.11),
//                                                     width: 1.0,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           8.0),
//                                                 ),
//                                                 child: Text(
//                                                   collateralVerifiedDate,
//                                                   style: const TextStyle(
//                                                       overflow:
//                                                           TextOverflow.ellipsis,
//                                                       color: Colors.black),
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       )
//                                     : TimePickerSpinnerPopUp(
//                                         barrierColor: Colors.black54,
//                                         mode: CupertinoDatePickerMode.date,
//                                         //initTime: DateTime.parse(dob.replaceAll('/', '.')),
//                                         minTime: DateTime.now().subtract(
//                                             const Duration(days: 25550)),
//                                         maxTime: DateTime.now()
//                                             .add(const Duration(days: 365)),
//                                         minuteInterval: 1,
//                                         padding: const EdgeInsets.fromLTRB(
//                                             12, 10, 12, 10),
//                                         cancelText: 'Cancel',
//                                         confirmText: 'OK',
//                                         pressType: PressType.singlePress,
//                                         //timeFormat: 'dd/MM/yyyy',
//                                         timeWidgetBuilder: (dateTime) {
//                                           return Row(
//                                             children: [
//                                               Expanded(
//                                                 child: Container(
//                                                   padding: const EdgeInsets
//                                                       .symmetric(
//                                                       vertical: 15,
//                                                       horizontal: 20),
//                                                   decoration: BoxDecoration(
//                                                     border: Border.all(
//                                                       color:
//                                                           const Color.fromRGBO(
//                                                               0, 0, 235, 0.11),
//                                                       width: 1.0,
//                                                     ),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             8.0),
//                                                   ),
//                                                   child: Text(
//                                                     collateralVerifiedDate,
//                                                     style: const TextStyle(
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                         color: Colors.black),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           );
//                                         },
//                                         onChange: (dateTime) {
//                                           // Implement your logic with select dateTime
//                                           setState(() {
//                                             collateralVerifiedDate =
//                                                 DateFormat('dd/MM/yyyy')
//                                                     .format(dateTime);
//                                             print(collateralVerifiedDate);
//                                           });
//                                         },
//                                       ),
//                               ],
//                             ),
//                           ),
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
//                       const SizedBox(height: 50),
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
//                       const SizedBox(
//                         height: 70,
//                       ),
//                     ],
//                   ),
//                 ),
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
//
//   void _displaySnackBar(String message) {
//     _showSnackBar(context, message);
//   }
//
//   /// Gets image dimensions so we never upscale (minWidth/minHeight are minimum output size).
//   Future<({double width, double height})?> _getImageDimensions(
//       File file) async {
//     try {
//       final bytes = await file.readAsBytes();
//       final completer = Completer<({double width, double height})?>();
//       ui.decodeImageFromList(bytes, (ui.Image image) {
//         if (!completer.isCompleted) {
//           completer.complete(
//               (width: image.width.toDouble(), height: image.height.toDouble()));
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
//   void _captureImage(
//       {required String type, required ImageSource source}) async {
//     Navigator.of(context).pop();
//
//     if (kIsWeb) {
//       final result = await FilePicker.platform
//           .pickFiles(type: FileType.image, allowMultiple: false);
//
//       if (result != null && result.files.isNotEmpty) {
//         final f = result.files.first;
//         final fileBytes = result.files.first.bytes;
//         final fileName = result.files.first.name;
//         print(fileName);
//         fileToBase64String(fileBytes!).then((value) {
//           // print(value);
//           if (type == "photo") {
//             setState(() {
//               selectedPhotobase64String = value;
//               // _capturedPhotoImage = file;
//             });
//           } else if (type == "id_front") {
//             setState(() {
//               selectedIdFrontImage = value;
//               // _capturedIdFrontImage = file;
//             });
//           } else if (type == "id_back") {
//             setState(() {
//               selectedIdBackImage = value;
//               // _capturedIdBackImage = file;
//             });
//           } else {
//             setState(() {
//               selectedSignaturebase64String = value;
//               // _capturedSignatureImage = file;
//             });
//           }
//           // print(value);
//         });
//
//         // image = XFile.fromData(f.bytes!, name: f.name, length: f.size);
//       }
//     } else {
//       XFile? image = await ImagePicker().pickImage(
//         source: source,
//         imageQuality: 60,
//         maxWidth: 1024,
//         maxHeight: 1024,
//       );
//       if (image != null) {
//         print("Image picked");
//
//         var file = File(image.path);
//         final compressedFile = await compressFile(file);
//         final fileToUse = compressedFile ?? file;
//
//         final fileBytes = await fileToUse.readAsBytes();
//         fileToBase64String(fileBytes).then((value) {
//           // print(value);
//           if (type == "photo") {
//             setState(() {
//               selectedPhotobase64String = value;
//               _capturedPhotoImage = fileToUse;
//             });
//           } else if (type == "id_front") {
//             setState(() {
//               selectedIdFrontImage = value;
//               _capturedIdFrontImage = fileToUse;
//             });
//           } else if (type == "id_back") {
//             setState(() {
//               selectedIdBackImage = value;
//               _capturedIdBackImage = fileToUse;
//             });
//           } else {
//             setState(() {
//               selectedSignaturebase64String = value;
//               _capturedSignatureImage = fileToUse;
//             });
//           }
//           print(value);
//         });
//
//         // Process and display the captured image
//         // You can show it in a Container or Image widget, save to a file, or send to the server.
//       }
//     }
//   }
//
//   Future<void> _pickPDF() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//     );
//
//     if (kIsWeb) {
//       if (result != null && result.files.isNotEmpty) {
//         final fileBytes = result.files.first.bytes!;
//         final fileName = result.files.first.name;
//
//         fileToBase64String(fileBytes).then((value) {
//           setState(() {
//             selectedPDF = result.files.first;
//             selectedPDFbase64String = value;
//             selectedPDFName = fileName;
//           });
//         });
//       }
//     } else {
//       if (result != null) {
//         File file = File(result.files.single.path!);
//         var bytes = await file.readAsBytes();
//         fileToBase64String(bytes).then((value) {
//           setState(() {
//             selectedPDFFile = file;
//             selectedPDFbase64String = value;
//             selectedPDFPath = result.files.single.path!;
//           });
//         });
//       } else {
//         // User canceled the file picker
//       }
//     }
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
// }
