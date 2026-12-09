// import 'dart:async';
// import 'dart:io';
//
// import 'package:animated_custom_dropdown/custom_dropdown.dart';
// import 'package:camera/camera.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_form_builder/flutter_form_builder.dart';
// import 'package:form_builder_validators/form_builder_validators.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:open_file/open_file.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// import '../../../core/models/customer_choices.dart';
// import '../../../core/themes/app_theme.dart';
// import '../../../core/utils/utils.dart';
// import '../../../helpers/build_input_decoration.dart';
// import '../../../helpers/custom_flat_button.dart';
//
// class CreateCustomerScreen extends StatefulWidget {
//   const CreateCustomerScreen({super.key});
//
//   @override
//   State<CreateCustomerScreen> createState() => _CreateCustomerScreenState();
// }
//
// class _CreateCustomerScreenState extends State<CreateCustomerScreen> {
//   List<CameraDescription>? cameras;
//   int currentStep = 0;
//   bool isFocused = false;
//
//   DateTime _selectedDate = DateTime.now();
//   late CameraController _cameraController;
//   File? _capturedImage;
//   File? selectedPDF;
//   String? selectedPDFPath;
//   CustomerChoice? choices;
//   bool fetchingChoices = true;
//   late Timer _inactivityTimer;
//   void _startInactivityTimer() {
//     _inactivityTimer = Timer(Duration(minutes: 6), () {
//       Navigator.of(context).pushNamedAndRemoveUntil("/login", (route) => false);
//     });
//   }
//
//   void _resetInactivityTimer() {
//     _inactivityTimer.cancel();
//     _startInactivityTimer();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//     getCustomerCreateInputChoices().then((value) {
//       setState(() {
//         choices = value;
//         fetchingChoices = false;
//       });
//     });
//     // Initialize the camera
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
//
//     _startInactivityTimer();
//   }
//
//   void _captureImage() async {
//     final XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.camera,
//       imageQuality: 60,
//       maxWidth: 1024,
//       maxHeight: 1024,
//     );
//   }
//
//   Future<void> _selectDateOfBirth(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null && picked != _selectedDate) {
//       setState(() {
//         _selectedDate = picked;
//         dateOfBirth.text = "${_selectedDate.toLocal()}".split(' ')[0];
//       });
//     }
//   }
//
//   Future<void> _selectIssueDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null && picked != _selectedDate) {
//       setState(() {
//         _selectedDate = picked;
//         issueDate.text = "${_selectedDate.toLocal()}".split(' ')[0];
//       });
//     }
//   }
//
//   Future<void> _selectAdressDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: _selectedDate,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2101),
//     );
//     if (picked != null && picked != _selectedDate) {
//       setState(() {
//         _selectedDate = picked;
//         addressFromDate.text = "${_selectedDate.toLocal()}".split(' ')[0];
//       });
//     }
//   }
//
//   Future<void> _pickPDF() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//     );
//     if (result != null) {
//       File file = File(result.files.single.path!);
//       setState(() {
//         selectedPDF = file;
//         selectedPDFPath = result.files.single.path!;
//       });
//     } else {
//       // User canceled the file picker
//     }
//   }
//
//   Future<void> requestPermissions() async {
//     final statusCamera = await Permission.camera.request();
//     final statusStorage = await Permission.storage.request();
//
//     if (statusCamera.isGranted && statusStorage.isGranted) {
//       // You have the necessary permissions, proceed with your camera and file operations.
//     } else {
//       // Permissions were denied. Handle this case, perhaps by showing a message to the user.
//       _displaySnackBar("No permissions were granted");
//     }
//   }
//
//   String defaultTitle = 'Select Title';
//   List<String> titleDropdownItems = ['Select Title', 'Mr', 'Mrs', 'Miss', 'Dr'];
//
//   String defaultGender = 'Select Gender';
//   List<String> genderDropdownItems = ['Select Gender', 'Male', 'Female'];
//
//   String defaultMaritalSt = 'Select Marital Status';
//   List<String> maritalStDropdownItems = [
//     'Select Marital Status',
//     'Married',
//     'Single'
//   ];
//
//   String defaultNationality = 'KENYAN';
//   List<String> nationalityDropdownItems = ['KENYAN'];
//
// //contact
//   String defaultPropertyType = 'Select Property Type';
//   List<String> propertyTypeDropdownItems = [
//     'Select Property Type',
//     'Rent',
//     'Family'
//   ];
//
//   String defaultAddressType = 'Select Address Type';
//   List<String> addressTypeDropdownItems = [
//     'Select Address Type',
//     'Rent',
//     'Family'
//   ];
//
//   String defaultDistrict = 'Select District';
//   List<String> districtDropdownItems = ['Select District', 'Nairobi', 'Kiambu'];
//
//   String defaultCity = 'Select City';
//   List<String> cityDropdownItems = ['Select City', 'Nairobi', 'Kiambu'];
//
//   String defaultState = 'Select State';
//   List<String> stateDropdownItems = ['Select State', 'Nairobi', 'Kiambu'];
//
//   String defaultCountry = 'Select Country';
//   List<String> countryDropdownItems = ['Select Country', 'Kenya'];
//
//   var formKey = GlobalKey<FormBuilderState>();
//   var formKey2 = GlobalKey<FormBuilderState>();
//   var formKey3 = GlobalKey<FormBuilderState>();
//   var formKey4 = GlobalKey<FormBuilderState>();
//   var formKey5 = GlobalKey<FormBuilderState>();
//
//   String firstName = "";
//   String middleName = "";
//   String lastName = "";
//   String idNumber = "";
//
//   String tin = "";
//
//   final amount = TextEditingController();
//   String phoneNumber = "";
//   String emailAddress = "";
//   String currentHome = "";
//   String poBox = "";
//   final addressFromDate = TextEditingController();
//
//   // final dateOfBirth = TextEditingController();
//   final address = TextEditingController();
//   final TextEditingController dateOfBirth = TextEditingController();
//   final TextEditingController issueDate = TextEditingController();
//
// //id
//   String defaultIdType = 'Select ID Type';
//   List<String> idTypeDropdownItems = [
//     'Select ID Type',
//     'National Id',
//     'Passport'
//   ];
//
// // acquition
//   String defaultMktCampaign = 'Select Market Campaign';
//   List<String> mktCampaignDropdownItems = [
//     'Select Market Campaign',
//     'Fliers',
//     'Advert'
//   ];
//
//   String defaultOpeningReason = 'Select Opening Reason';
//   List<String> openingReasonDropdownItems = [
//     'Select Opening Reason',
//     'Savings',
//     'Loan'
//   ];
//
//   String defaultIndustry = 'Select Industry Sector';
//   List<String> industryDropdownItems = [
//     'Select Industry Sector',
//     'Agriculture',
//     'Industry'
//   ];
//
//   String defaultTaxGroup = 'Select Tax Group';
//   List<String> taxGroupDropdownItems = [
//     'Select Tax Group',
//     'Taxable',
//     'Tax Exempted'
//   ];
//
//   //document
//   String defaultDocType = 'Select Document Type';
//   List<String> docTypeDropdownItems = [
//     'Select Document Type',
//     'Home Visit',
//     'Business Permit'
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: false,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//             backgroundColor: Colors.white,
//             elevation: 0,
//             title: Text(
//               "Customer Creation",
//               style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                   fontWeight: FontWeight.w500,
//                   color: const Color.fromRGBO(0, 82, 180, 1),
//                   fontSize: 18),
//               textAlign: TextAlign.start,
//             ),
//             leading: IconButton(
//                 onPressed: () {
//                   Navigator.of(context).pushReplacementNamed('/home');
//                 },
//                 icon: const Icon(Icons.arrow_back_sharp,
//                     color: AppTheme.buttonColor)),
//             systemOverlayStyle: const SystemUiOverlayStyle(
//               statusBarColor: Colors.white,
//               statusBarIconBrightness: Brightness.dark,
//             )),
//         body: GestureDetector(
//           onTap: () {
//             _resetInactivityTimer();
//           },
//           child: Theme(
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
//                 : Stepper(
//                     type: StepperType.horizontal,
//                     steps: getSteps(choices),
//                     currentStep: currentStep,
//                     onStepContinue: () {
//                       final isLastStep =
//                           currentStep == getSteps(choices!).length - 1;
//
//                       if (isLastStep) {
//                         print("Completed");
//                         _showSnackBar(context, "Customer created. Click Next");
//                         //send data to backend
//                       } else {
//                         setState(() {
//                           currentStep += 1;
//                         });
//                         print("Current step $currentStep");
//                         if (currentStep == 0) {
//                           if (formKey.currentState != null) {
//                             formKey.currentState!.save();
//                             if (formKey.currentState!.validate()) {
//                               print(
//                                   "first name = ${formKey.currentState!.value['first_name']}");
//                               setState(() {
//                                 firstName =
//                                     formKey.currentState!.value['first_name'];
//                                 middleName =
//                                     formKey.currentState!.value['middle_name'];
//                                 lastName =
//                                     formKey.currentState!.value['last_name'];
//                                 idNumber = formKey.currentState!.value['id_no'];
//                                 tin = formKey.currentState!.value['kra_pin'];
//                                 currentStep += 1;
//                               });
//                             }
//                           } else {
//                             print("FormKey.isnull");
//                           }
//
//                           // setState(() {
//                           //   currentStep += 1;
//                           // });
//                         } else if (currentStep == 1) {
//                           // setState(() {
//                           //   currentStep += 1;
//                           // });
//                         }
//                       }
//                     },
//                     onStepTapped: (step) => setState(() => currentStep = step),
//                     onStepCancel: currentStep == 0
//                         ? null
//                         : () => setState(() => currentStep -= 1),
//                     controlsBuilder:
//                         (BuildContext context, ControlsDetails details) {
//                       return Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 0.0, vertical: 20),
//                         child: Row(
//                           children: <Widget>[
//                             if (details.onStepContinue != null)
//                               Expanded(
//                                 child: CustomFlatButton(
//                                   onPressed: details.onStepContinue,
//                                   color: AppTheme.buttonColor,
//                                   text: "Next",
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             if (details.onStepCancel != null)
//                               const SizedBox(width: 16),
//                             if (details.onStepCancel != null)
//                               Expanded(
//                                 child: CustomFlatButton(
//                                   onPressed: details.onStepCancel,
//                                   color: Colors.white,
//                                   text: "Back",
//                                   fontSize: 14,
//                                   textColor: AppTheme.buttonColor,
//                                 ),
//                               ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   List<Step> getSteps(
//     CustomerChoice? choices,
//   ) {
//     final List<String>? maritalStatuses = choices?.maritalStatuses;
//     final List<String>? districts = choices?.districts;
//     final List<String>? states = choices?.states;
//     final List<String>? countries = choices?.countries;
//     final List<String>? industries = choices?.industries;
//     final List<String>? cities = choices?.cities;
//     final List<String>? documentTypes = choices?.documentTypes;
//     final List<String>? marketingReasons = choices?.marketingReasons;
//     final List<String>? genders = choices?.genders;
//     final List<String>? taxExemptTypes = choices?.taxExemptTypes;
//     final List<String> nationalities = ["221~KENYAN"];
//     final List<String> idTypes = ["10~National ID Card"];
//     final List<String>? propertyTypes = choices?.propertyTypes;
//     final String? operation = choices?.operation;
//     final List<String>? addressTypes = choices?.addressTypes;
//     final List<String>? titles = choices?.titles;
//     var searchOptions = ["Customer number", "Id number"];
//     TextEditingController titlesCtrl = TextEditingController(text: titles?[0]);
//     String selectedSearchType = searchOptions[0];
//
//     bool showDocument = false;
//     return [
//       Step(
//         state: currentStep > 0 ? StepState.complete : StepState.indexed,
//         isActive: currentStep >= 0,
//         title: const Text("Basic Info "),
//         content: SingleChildScrollView(
//           child: FormBuilder(
//             key: GlobalKey<FormBuilderState>(),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 FormBuilder(
//                   key: formKey,
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Row(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Search by ",
//                               style: TextStyle(
//                                   color: Color.fromRGBO(20, 20, 43, 1)),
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
//                       const SizedBox(
//                         height: 10,
//                       ),
//                       const SizedBox(
//                         height: 20,
//                       ),
//                       const SizedBox(height: 4),
//                       FormBuilderTextField(
//                         cursorColor: Colors.black,
//                         name: 'number',
//                         keyboardType: TextInputType.number,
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
//                 ),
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
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color.fromRGBO(0, 0, 235, 0.11),
//                       width: 1.0,
//                     ),
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: CustomDropdown(
//                       hintText: 'Select title',
//                       items: titles,
//                       controller: titlesCtrl,
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                 ),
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
//                   initialValue: firstName,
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
//                   name: 'middle_name',
//                   initialValue: middleName,
//                   decoration: buildInputDecoration(
//                     context,
//                     inputLabel: "",
//                     inputHint: '',
//                     backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                     borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                   ),
//                   validator: FormBuilderValidators.compose([
//                     FormBuilderValidators.required(
//                         errorText: "Please enter middle name"),
//                   ]),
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
//                   initialValue: lastName,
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
//                   ]),
//                 ),
//
//                 const SizedBox(height: 10),
//                 //DATE OF BIRTH
//                 Padding(
//                   padding: const EdgeInsets.all(5.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       TextField(
//                         // controller: dateOfBirth,
//                         controller: dateOfBirth,
//                         readOnly: true,
//                         onTap: () => _selectDateOfBirth(context),
//                         decoration: InputDecoration(
//                           labelText: 'Select Date of Birth',
//                           suffixIcon: const Icon(Icons.calendar_today),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12.0),
//                           ),
//                           contentPadding: const EdgeInsets.symmetric(
//                               vertical: 10.0, horizontal: 12.0),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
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
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color.fromRGBO(0, 0, 235, 0.11),
//                       width: 1.0,
//                     ),
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: CustomDropdown(
//                       hintText: 'Select gender',
//                       items: genders,
//                       controller: TextEditingController(),
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                 ),
//
//                 const SizedBox(height: 10),
//                 const Row(
//                   children: [
//                     Padding(
//                       padding: EdgeInsets.only(left: 8),
//                       child: Text(
//                         "Nationality ",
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
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color.fromRGBO(0, 0, 235, 0.11),
//                       width: 1.0,
//                     ),
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: CustomDropdown(
//                       hintText: 'Select nationality',
//                       items: nationalities,
//                       controller: TextEditingController(),
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                 ),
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
//                   initialValue: tin,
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
//                 Container(
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color.fromRGBO(0, 0, 235, 0.11),
//                       width: 1.0,
//                     ),
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                   child: CustomDropdown(
//                       hintText: 'Select marital Status',
//                       items: maritalStatuses,
//                       controller: TextEditingController(),
//                       selectedStyle:
//                           const TextStyle(fontWeight: FontWeight.normal),
//                       onChanged: (value) {
//                         print('Selected search: $value');
//                         // setState(() {
//                         //   selectedSearchType = value;
//                         // });
//                       }),
//                 ),
//
//                 const SizedBox(height: 10),
//               ],
//             ),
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
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select property type',
//                         items: propertyTypes,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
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
//
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select address type',
//                         items: addressTypes,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
//                   ),
//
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
//                     initialValue: emailAddress,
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
//                     initialValue: emailAddress,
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
//                           "District ",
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
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select district',
//                         items: districts,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
//                   ),
//                   const SizedBox(height: 10),
//                   //City
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "City ",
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
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select city',
//                         items: cities,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
//                   ),
//                   const SizedBox(height: 10),
//                   //State
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "State ",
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
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select state',
//                         items: states,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
//                   ),
//                   const SizedBox(height: 10),
//                   //Country
//                   const Row(
//                     children: [
//                       Padding(
//                         padding: EdgeInsets.only(left: 8),
//                         child: Text(
//                           "Country ",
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
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select country',
//                         items: countries,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
//                   ),
//                   const SizedBox(height: 10),
//                   //ADDRESS FROM DATE
//                   Padding(
//                     padding: const EdgeInsets.all(5.0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: <Widget>[
//                         TextField(
//                           controller: addressFromDate,
//                           readOnly: true,
//                           onTap: () => _selectAdressDate(context),
//                           decoration: InputDecoration(
//                             labelText: 'Select Address From Date',
//                             suffixIcon: const Icon(Icons.calendar_today),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12.0),
//                             ),
//                             contentPadding: const EdgeInsets.symmetric(
//                                 vertical: 10.0, horizontal: 12.0),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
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
//
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   color: const Color.fromRGBO(0, 0, 235, 0.11),
//                   width: 1.0,
//                 ),
//                 borderRadius: BorderRadius.circular(10.0),
//               ),
//               child: CustomDropdown(
//                   hintText: 'Select id type',
//                   items: idTypes,
//                   controller: TextEditingController(),
//                   selectedStyle: const TextStyle(fontWeight: FontWeight.normal),
//                   onChanged: (value) {
//                     print('Selected search: $value');
//                     // setState(() {
//                     //   selectedSearchType = value;
//                     // });
//                   }),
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
//               initialValue: idNumber,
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
//             SizedBox(
//                 height: MediaQuery.of(context).size.height * .55,
//                 child: const SizedBox(height: 10)),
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
//
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select market campaign',
//                         items: marketingReasons,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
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
//
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select opening reason',
//                         items: openingReasonDropdownItems,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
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
//
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown.search(
//                         hintText: 'Select industry sector',
//                         items: industries,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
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
//
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select tax group',
//                         items: taxExemptTypes,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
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
//                   Container(
//                     decoration: BoxDecoration(
//                       border: Border.all(
//                         color: const Color.fromRGBO(0, 0, 235, 0.11),
//                         width: 1.0,
//                       ),
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                     child: CustomDropdown(
//                         hintText: 'Select document type',
//                         items: docTypeDropdownItems,
//                         controller: TextEditingController(),
//                         selectedStyle:
//                             const TextStyle(fontWeight: FontWeight.normal),
//                         onChanged: (value) {
//                           print('Selected search: $value');
//
//                           // setState(() {
//                           //   selectedSearchType = value;
//                           // });
//                         }),
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   if (selectedPDF == null)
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
//                   if (selectedPDF != null)
//                     InkWell(
//                       onTap: () => OpenFile.open(selectedPDF?.path),
//                       child: ListTile(
//                         leading: const Icon(
//                           Icons.document_scanner_outlined,
//                           size: 45,
//                         ),
//                         title: const Text("Selected document"),
//                         isThreeLine: true,
//                         subtitle:
//                             Text("Name: ${selectedPDF?.path.split('/').last}"),
//                         visualDensity:
//                             const VisualDensity(horizontal: -4, vertical: -4),
//                         dense: false,
//                         contentPadding: const EdgeInsets.symmetric(
//                             vertical: 3, horizontal: 10),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           side: const BorderSide(
//                             color: Color.fromRGBO(0, 0, 235, 0.11),
//                           ),
//                         ),
//                       ),
//                     ),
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
//                           _captureImage();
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
//                           width: MediaQuery.of(context).size.width * .45,
//                           height: MediaQuery.of(context).size.width * .45,
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Image(
//                                 image: const AssetImage(
//                                     "assets/images/image_placeholder.png"),
//                                 height: MediaQuery.of(context).size.width * .30,
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                     right: 20, left: 20, bottom: 20),
//                                 child: Row(
//                                   children: [
//                                     Expanded(
//                                       child: ElevatedButton(
//                                         onPressed: () {
//                                           requestPermissions();
//                                           _captureImage();
//                                         },
//                                         child: const Text('Capture image'),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       InkWell(
//                         onTap: () {
//                           requestPermissions();
//                           _captureImage();
//                         },
//                         child: Container(
//                           decoration: BoxDecoration(
//                             image: const DecorationImage(
//                                 image: AssetImage(
//                                     "assets/images/signature_placeholder.png")),
//                             borderRadius:
//                                 const BorderRadius.all(Radius.circular(10)),
//                             border: Border.all(
//                               color: const Color.fromRGBO(219, 219, 219, 1),
//                               width: 2.0,
//                             ),
//                           ),
//                           width: MediaQuery.of(context).size.width * .45,
//                           height: MediaQuery.of(context).size.width * .45,
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Padding(
//                                 padding: const EdgeInsets.all(20.0),
//                                 child: Row(
//                                   children: [
//                                     Expanded(
//                                       child: ElevatedButton(
//                                         onPressed: () {
//                                           requestPermissions();
//                                           _captureImage();
//                                         },
//                                         child: const Text('Capture signature'),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   // Display the captured image here
//                   if (_capturedImage != null)
//                     Image.file(
//                       _capturedImage!,
//                       width: 200,
//                       height: 200,
//                     ),
//                   // Signature
//
//                   // Display the captured image here
//                   if (_capturedImage != null)
//                     Image.file(
//                       _capturedImage!,
//                       width: 200,
//                       height: 200,
//                     ),
//
//                   const SizedBox(height: 10),
//                   //next button
//
//                   SizedBox(
//                     height: MediaQuery.of(context).size.height * .35,
//                   )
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
//
//   void _displaySnackBar(String message) {
//     _showSnackBar(context, message);
//   }
// }
