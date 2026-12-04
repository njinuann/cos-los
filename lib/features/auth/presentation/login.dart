// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:animated_text_kit/animated_text_kit.dart';
// import 'package:nawiriapp/core/constants/Constants.dart';
// import 'package:nawiriapp/core/encryption/encryption.dart';
// import 'package:nawiriapp/core/themes/app_theme.dart';
// import 'package:nawiriapp/core/utils/utils.dart';
// import 'package:nawiriapp/helpers/custom_flat_button.dart';
// import 'package:nawiriapp/helpers/custom_input.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   var formKey = GlobalKey<FormFieldState>();
//
//   TextEditingController unameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//
//   bool isLoading = false;
//   DateTime? _lastBackPress;
//   static const _doubleBackWindow = Duration(seconds: 2);
//
//   @override
//   void initState() {
//     super.initState();
//     // WidgetsBinding.instance.addPostFrameCallback((_) async {
//     //   startVerification();
//     // });
//   }
//
//   Future<void> startVerification() async {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return PopScope(
//           canPop: false,
//           child: const AlertDialog(
//             surfaceTintColor: Colors.white,
//             backgroundColor: Colors.white,
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Padding(
//                   padding: EdgeInsets.all(20.0),
//                   child: CircularProgressIndicator(
//                     color: AppTheme.buttonColor,
//                   ),
//                 ),
//                 SizedBox(height: 16),
//                 Text("Verifying device..."),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//
//     // Perform the verification
//     String? deviceId;
//
//     String tranId = DateTime.now().millisecondsSinceEpoch.toString();
//     if (kIsWeb) {
//       deviceId = "UE1A.230829.030";
//     } else {
//       //deviceId="5F0M.DQTCOU.55U";
//
//       deviceId = getDeviceIdSync();
//       //deviceId = getDeviceIdSync();
//     }
//     //Default a Device ID Here
//     //deviceId="S1FI.JPN60Y.01F";
//
//     String? encryptedId = EICrypt.encrypt(deviceId!);
//     print("Encrypted id : $encryptedId");
//     print("URL : ${Constants.url}");
//
//     var client = http.Client();
//
//     try {
//       var response = await client
//           .post(Uri.parse(Constants.url),
//               headers: {"Content-Type": "application/json"},
//               body: jsonEncode({
//                 Constants.OPERATION: Constants.IDENTIFY_AGENT,
//                 Constants.TRAN_ID: tranId,
//                 Constants.DEVICE_ID: encryptedId,
//                 Constants.FIREBASE_DEVICE_TOKEN: "kim"
//               }))
//           .timeout(const Duration(seconds: 35), onTimeout: () {
//         print("timeout");
//         throw Exception("Please check your internet connection");
//       });
//       print("****************$response");
//       print(response.statusCode);
//       SharedPreferences prefs;
//       prefs = await SharedPreferences.getInstance();
//       if (response.statusCode != 200) {
//         Navigator.of(context).pop();
//         var decodedResponse =
//             jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//         var responseMsg = decodedResponse['RESPONSE_MSG'] as String;
//         print("Fail response $responseMsg");
//         showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (context) => WillPopScope(
//             onWillPop: () async => false,
//             child: AlertDialog(
//               surfaceTintColor: Colors.white,
//               backgroundColor: Colors.white,
//               title: const Text(
//                 'Error',
//                 textAlign: TextAlign.center,
//               ),
//               contentPadding:
//                   const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//               content: SizedBox(
//                 width: MediaQuery.of(context).size.width * .55,
//                 child: const Text(
//                     'An error occurred during agent verification. Check your internet and then retry'),
//               ),
//               actions: <Widget>[
//                 Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       SizedBox(
//                         width: 150,
//                         child: CustomFlatButton(
//                             onPressed: () {
//                               Navigator.of(context).pop();
//                               startVerification();
//                             },
//                             color: AppTheme.successColor,
//                             text: "Retry"),
//                       ),
//                       const SizedBox(
//                         width: 20,
//                       ),
//                       SizedBox(
//                         width: 150,
//                         child: CustomFlatButton(
//                             onPressed: () => {exit(0)},
//                             color: Colors.red,
//                             text: "Exit"),
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       } else {
//         var decodedResponse =
//             jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//         var responseCode = decodedResponse['RESPONSE_CODE'] as String;
//         print("Response code : $responseCode");
//         if (responseCode == Constants.XAPI_APPROVED) {
//           print("here");
//           Navigator.of(context).pop();
//         }
//         // else if(responseCode == Constants.ERR_RESET_PASSWORD ){
//         //   print("reset");
//         //   prefs.setString("change_password_type", "reset");
//         //
//         //   Navigator.of(context).pushNamedAndRemoveUntil(
//         //       "/change/password", (route) => false);
//         //
//         //   //return true;
//         // }
//         else {
//           Navigator.of(context).pop();
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder: (context) => PopScope(
//               canPop: false,
//               onPopInvoked: (context) {
//                 // Handle back navigation
//                 exit(0);
//               },
//               child: AlertDialog(
//                 surfaceTintColor: Colors.white,
//                 backgroundColor: Colors.white,
//                 elevation: 6,
//                 title: const Text(
//                   'Error',
//                   textAlign: TextAlign.center,
//                 ),
//                 contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                 content: SizedBox(
//                   width: MediaQuery.of(context).size.width * .6,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         decodedResponse['RESPONSE_MSG'] as String,
//                       ),
//                       const SizedBox(
//                         height: 10,
//                       ),
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Text(
//                             "Device Id: ",
//                             style: TextStyle(
//                               fontSize: 20,
//                             ),
//                           ),
//                           Text(
//                             deviceId ?? "",
//                             style: const TextStyle(
//                                 fontSize: 20, fontWeight: FontWeight.w900),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 actions: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.only(
//                         top: 15.0, bottom: 30, right: 30, left: 30),
//                     child: CustomFlatButton(
//                         onPressed: () => {exit(0)},
//                         color: AppTheme.buttonColor,
//                         text: "Exit"),
//                   )
//                 ],
//               ),
//             ),
//           );
//         }
//       }
//
//       print(response.body.toString());
//     } on Exception catch (_, exce) {
//       //   Show errors
//
//       Navigator.of(context).pop();
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => AlertDialog(
//           surfaceTintColor: Colors.white,
//           backgroundColor: Colors.white,
//           elevation: 6,
//           title: const Text(
//             'Error',
//             textAlign: TextAlign.center,
//           ),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//           content: SizedBox(
//             width: MediaQuery.of(context).size.width * .6,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   "Server connection failed. Please retry",
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Expanded(
//                       child: const Text(
//                         "Device Id: ",
//                         style: TextStyle(
//                           fontSize: 20,
//                         ),
//                       ),
//                     ),
//                     Text(
//                       deviceId ?? "",
//                       style: const TextStyle(
//                           fontSize: 20, fontWeight: FontWeight.w900),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           actions: <Widget>[
//             Padding(
//               padding: const EdgeInsets.only(
//                   top: 15.0, bottom: 30, right: 30, left: 30),
//               child: CustomFlatButton(
//                   onPressed: () => {exit(0)},
//                   color: AppTheme.buttonColor,
//                   text: "Exit"),
//             )
//           ],
//         ),
//       );
//     } finally {
//       client.close();
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         final now = DateTime.now();
//         if (_lastBackPress != null &&
//             now.difference(_lastBackPress!) < _doubleBackWindow) {
//           SystemNavigator.pop();
//           return false;
//         }
//         _lastBackPress = now;
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Press back again to exit')),
//         );
//         return false;
//       },
//       child: Scaffold(
//         // backgroundColor: Colors.white,
//         appBar: AppBar(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           systemOverlayStyle: const SystemUiOverlayStyle(
//             statusBarColor: Colors.transparent,
//             statusBarIconBrightness: Brightness.dark,
//           ),
//         ),
//         extendBodyBehindAppBar: true,
//         body: Padding(
//           padding: const EdgeInsets.all(0.0),
//           child: Container(
//             height: MediaQuery.of(context).size.height,
//             width: MediaQuery.of(context).size.width,
//             // decoration: BoxDecoration(
//             //   image: DecorationImage(
//             //     image: AssetImage("assets/images/bridge_bg.png"),
//             //     fit: BoxFit.cover,
//             //   ),
//             // ),
//             child: Center(
//                 child: Card(
//               color: Colors.transparent,
//               elevation: 3,
//               shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(10))),
//               clipBehavior: Clip.antiAliasWithSaveLayer,
//               child: Container(
//                 width: kIsWeb
//                     ? MediaQuery.of(context).size.width * .4
//                     : MediaQuery.of(context).size.width * .8,
//                 // height: MediaQuery.of(context).size.width * .9,
//                 color: Color.fromRGBO(236, 34, 48, 1.0),
//                 child: Padding(
//                   padding: const EdgeInsets.all(20.0),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // FormBuilder(
//                       //   key: formKey,
//                       //   child: Expanded(
//                       //     child: Column(
//                       //
//                       //       crossAxisAlignment: CrossAxisAlignment.start,
//                       //       children: [
//                       //         const Row(
//                       //           children: [
//                       //             Padding(
//                       //               padding: EdgeInsets.only(left: 8),
//                       //               child: Text(
//                       //                 "Current password ",
//                       //                 textAlign: TextAlign.start,
//                       //               ),
//                       //             ),
//                       //             Padding(
//                       //               padding: EdgeInsets.only(bottom: 3),
//                       //               child: Text(
//                       //                 "*",
//                       //                 style: TextStyle(color: Colors.red),
//                       //                 textAlign: TextAlign.start,
//                       //               ),
//                       //             ),
//                       //           ],
//                       //         ),
//                       //
//                       //         const SizedBox(height:4),FormBuilderTextField(
//                       // cursorColor: Colors.black,
//                       //           name: 'current_password',
//                       //           decoration: buildInputDecoration(
//                       //               context,
//                       //               prefixIcon: const Icon(
//                       //                 Icons.lock_outline,
//                       //                 color: AppTheme.iconColor,
//                       //               ),
//                       //               inputLabel: "",
//                       //               inputHint: '',
//                       //               backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       //               borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                       //               isPassword: true
//                       //           ),
//                       //           validator: FormBuilderValidators.compose([
//                       //             FormBuilderValidators.required(errorText: "Please enter your current password"),
//                       //           ]),
//                       //         ),
//                       //         const SizedBox(
//                       //           height: 30,
//                       //         ),
//
//                       //
//                       //         const SizedBox(height:4),FormBuilderTextField(
//                       // cursorColor: Colors.black,
//                       //           name: 'password',
//                       //           decoration: buildInputDecoration(
//                       //               context,
//                       //               prefixIcon: const Icon(
//                       //                 Icons.lock_outline,
//                       //                 color: AppTheme.iconColor,
//                       //               ),
//                       //               inputLabel: "",
//                       //               inputHint: '',
//                       //               backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
//                       //               borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
//                       //               isPassword: true
//                       //           ),
//                       //           validator: FormBuilderValidators.compose([
//                       //             FormBuilderValidators.required(errorText: "Please enter your new password"),
//                       //           ]),
//                       //         ),
//                       //         const SizedBox(
//                       //           height: 30,
//                       //         ),
//                       //
//                       //       ],
//                       //     ),
//                       //   ),
//                       // ),
//                       SizedBox(
//                         height: MediaQuery.of(context).size.height * .015,
//                       ),
//                       Image(
//                         image: const AssetImage(
//                           "assets/icons/nw_logo.png",
//                         ),
//                         height: MediaQuery.of(context).size.height * .15,
//                         width: MediaQuery.of(context).size.width * .6,
//                       ),
//                       // Text("VF Rwanda", style: TextStyle(fontSize: 32),),
//                       AnimatedTextKit(
//                         animatedTexts: [
//                           TypewriterAnimatedText(
//                             'Pamoja Tunawiri.',
//                             textStyle: const TextStyle(
//                               // fontSize: 32.0,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             speed: const Duration(milliseconds: 50),
//                           ),
//                         ],
//                         totalRepeatCount: 1,
//                         pause: const Duration(milliseconds: 20),
//                         displayFullTextOnTap: false,
//                         stopPauseOnTap: false,
//                       ),
//                       SizedBox(
//                         height: 10,
//                       ),
//                       SizedBox(
//                         height: MediaQuery.of(context).size.height * .01,
//                       ),
//                       const Row(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Username ",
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
//                       const SizedBox(
//                         height: 5,
//                       ),
//                       CustomInput(
//                         controller: unameController,
//                         inputHint: "",
//                         inputHintColor: AppTheme.buttonColor,
//                         prefixIcon: const Icon(Icons.person_2,
//                             color: AppTheme.buttonColor),
//                         name: 'uname',
//                       ),
//                       SizedBox(
//                         height: MediaQuery.of(context).size.height * .02,
//                       ),
//                       const Row(
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(left: 8),
//                             child: Text(
//                               "Password ",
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
//                       const SizedBox(
//                         height: 5,
//                       ),
//                       CustomInput(
//                         controller: passwordController,
//                         isPassword: true,
//                         inputHintColor: AppTheme.buttonColor,
//                         prefixIcon: const Icon(
//                           Icons.lock_open,
//                           color: AppTheme.buttonColor,
//                         ),
//                         name: 'pword',
//                         inputHint: '',
//                       ),
//                       SizedBox(
//                         height: MediaQuery.of(context).size.height * .02,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(top: 15.0, bottom: 30),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             isLoading
//                                 ? Center(
//                                     child: const SizedBox(
//                                       width: 15,
//                                       height: 15,
//                                       child: CircularProgressIndicator(
//                                         strokeWidth: 2,
//                                         color: AppTheme.iconColor,
//                                       ),
//                                     ),
//                                   )
//                                 : Expanded(
//                                     child: CustomFlatButton(
//                                         onPressed: () {
//                                           if (unameController
//                                                   .value.text.isNotEmpty &&
//                                               passwordController
//                                                   .value.text.isNotEmpty) {
//                                             // setState(() {
//                                             //   isLoading = true;
//                                             // });
//                                             // signInWithEmailAndPassword(
//                                             //         unameController.value.text
//                                             //             .trim()
//                                             //             .toUpperCase(),
//                                             //         passwordController
//                                             //             .value.text
//                                             //             .trim())
//                                             //     .then((value) async {
//                                             //   if (value!) {
//                                             //     setState(() {
//                                             //       isLoading = false;
//                                             //     });
//                                                 Navigator.of(context)
//                                                     .pushNamedAndRemoveUntil(
//                                                         "/home",
//                                                         (route) => false);
//                                             //   } else {
//                                             //     //Show error
//                                             //     // ScaffoldMessenger.of(context).showSnackBar(
//                                             //     //   SnackBar(
//                                             //     //     content: Text('Login failed. Please try again '),
//                                             //     //   ),
//                                             //     // );
//                                             //   }
//                                             // });
//                                           } else {
//                                             FocusScope.of(context).unfocus();
//                                             showSnackBar(context,
//                                                 "Please provide username and password");
//                                           }
//                                         },
//                                         color: AppTheme.buttonColor,
//                                         text: "Login"),
//                                   ),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             )),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<bool?> signInWithEmailAndPassword(
//       String username, String password) async {
//     String? deviceId;
//
//     String tranId = DateTime.now().millisecondsSinceEpoch.toString();
//     if (kIsWeb) {
//       // deviceId = "UE1A.230829.030";
//     } else {
//       deviceId = getDeviceIdSync();
//     }
//
//     String? encryptedId = EICrypt.encrypt(deviceId!);
//     String? encryptedUserName = EICrypt.encrypt(username);
//     String? encryptedPassword = EICrypt.encrypt(password);
//     print("Encrypted id : ${Constants.url}");
//     var client = http.Client();
//
//     try {
//       var response = await client
//           .post(Uri.parse(Constants.url),
//               headers: {"Content-Type": "application/json"},
//               body: jsonEncode({
//                 Constants.OPERATION: Constants.LOGIN,
//                 Constants.TRAN_ID: tranId,
//                 Constants.DEVICE_ID: encryptedId,
//                 Constants.USERNAME: encryptedUserName,
//                 Constants.PASSWORD: encryptedPassword,
//                 Constants.FIREBASE_DEVICE_TOKEN: "kim"
//               }))
//           .timeout(const Duration(seconds: 35), onTimeout: () {
//         print("timeout");
//
//         throw Exception("Please check your internet connection");
//       }).catchError(() {
//         print("Error");
//       });
//
//       print("Response ${response.body}");
//       if (response.statusCode != 200) {
//         return false;
//       } else {
//         var decodedResponse =
//             jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//         var responseCode = decodedResponse['RESPONSE_CODE'] as String;
//
//         print("Response code : $responseCode");
//
//         SharedPreferences prefs;
//         prefs = await SharedPreferences.getInstance();
//         if (responseCode == Constants.XAPI_APPROVED) {
//           print("approved");
//           var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'];
//           var agentName = EICrypt.encrypt(username.trim());
//
//           var roles = decodedResponse['USER_ROLES'];
//
//           prefs.setInt('timeout_duration', timeoutPeriod as int);
//           prefs.setBool("change_password", false);
//           prefs.setString("user_role", roles[Constants.BU_ROLE_NAME] ?? "");
//           prefs.setString("branch", roles[Constants.BU_NAME] ?? "");
//           print("Login branch : ${prefs.getString("branch")}");
//           prefs.setString("agent_name", agentName!);
//
//           // return true;
//
//           setState(() {
//             isLoading = false;
//           });
//           if (roles[Constants.BU_ROLE_NAME] == null) {
//             showDialog(
//               context: context,
//               barrierDismissible: false,
//               builder: (context) => PopScope(
//                 canPop: false,
//                 onPopInvoked: (context) {
//                   exit(0);
//                 },
//                 child: AlertDialog(
//                   elevation: 6,
//                   title: const Text(
//                     'Error',
//                     textAlign: TextAlign.center,
//                   ),
//                   contentPadding:
//                       const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                   content: SizedBox(
//                     width: MediaQuery.of(context).size.width * .6,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           "Default role not found. Please contact system administrator",
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             const Text(
//                               "Device Id: ",
//                               style: TextStyle(
//                                 fontSize: 20,
//                               ),
//                             ),
//                             Text(
//                               deviceId ?? "",
//                               style: const TextStyle(
//                                   fontSize: 20, fontWeight: FontWeight.w900),
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                   actions: <Widget>[
//                     Padding(
//                       padding: const EdgeInsets.only(
//                           top: 15.0, bottom: 30, right: 30, left: 30),
//                       child: CustomFlatButton(
//                           onPressed: () => {exit(0)},
//                           color: AppTheme.buttonColor,
//                           text: "Exit"),
//                     )
//                   ],
//                 ),
//               ),
//             );
//           } else {
//             prefs.setInt('timeout_duration', timeoutPeriod as int);
//             prefs.setBool("change_password", false);
//             prefs.setString("user_role", roles[Constants.BU_ROLE_NAME]);
//             prefs.setString("branch", roles[Constants.BU_NAME]);
//             print("Login branch : ${prefs.getString("branch")}");
//             prefs.setString("agent_name", agentName!);
//
//             return true;
//           }
//         } else if (responseCode == Constants.ERR_DEVICE_NOT_REGISTERED) {
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder: (context) => PopScope(
//               canPop: false,
//               onPopInvoked: (context) {
//                 exit(0);
//               },
//               child: AlertDialog(
//                 elevation: 6,
//                 title: const Text(
//                   'Error',
//                   textAlign: TextAlign.center,
//                 ),
//                 contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                 content: SizedBox(
//                   width: MediaQuery.of(context).size.width * .6,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         decodedResponse['RESPONSE_MSG'] as String,
//                       ),
//                       const SizedBox(
//                         height: 10,
//                       ),
//                       Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Text(
//                             "Device Id: ",
//                             style: TextStyle(
//                               fontSize: 20,
//                             ),
//                           ),
//                           Text(
//                             deviceId ?? "",
//                             style: const TextStyle(
//                                 fontSize: 20, fontWeight: FontWeight.w900),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 actions: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.only(
//                         top: 15.0, bottom: 30, right: 30, left: 30),
//                     child: CustomFlatButton(
//                         onPressed: () => {exit(0)},
//                         color: AppTheme.buttonColor,
//                         text: "Exit"),
//                   )
//                 ],
//               ),
//             ),
//           );
//         } else {
//           setState(() {
//             isLoading = false;
//           });
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder: (context) => PopScope(
//               canPop: false,
//               onPopInvoked: (context) {
//                 exit(0);
//               },
//               child: AlertDialog(
//                 elevation: 6,
//                 title: const Text(
//                   'Error',
//                   textAlign: TextAlign.center,
//                 ),
//                 contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//                 content: SizedBox(
//                   width: MediaQuery.of(context).size.width * .6,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Text(
//                         decodedResponse['RESPONSE_MSG'] as String,
//                       ),
//                       const SizedBox(
//                         height: 10,
//                       ),
//                     ],
//                   ),
//                 ),
//                 actions: <Widget>[
//                   Padding(
//                     padding: const EdgeInsets.only(
//                         top: 15.0, bottom: 30, right: 30, left: 30),
//                     child: CustomFlatButton(
//                         onPressed: () => {Navigator.of(context).pop()},
//                         color: AppTheme.buttonColor,
//                         text: "Retry"),
//                   )
//                 ],
//               ),
//             ),
//           );
//         }
//       }
//
//       print(response.body.toString());
//
//       return false;
//     } on Exception catch (_, e) {
//       print("Here");
//       print(e.toString());
//       Navigator.of(context).pop();
//       if (e.toString().contains("SocketException")) {
//         // Handle the "no internet" error here
//         showDialog(
//           context: context,
//           barrierDismissible: false,
//           builder: (context) => AlertDialog(
//             title: const Text('No Internet', textAlign: TextAlign.center),
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
//             content: SizedBox(
//               width: MediaQuery.of(context).size.width * .6,
//               child: const Text(
//                   'Please check your internet connection and then retry.'),
//             ),
//             actions: <Widget>[
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     SizedBox(
//                       width: 150,
//                       child: CustomFlatButton(
//                         onPressed: () {
//                           Navigator.of(context).pop();
//                           startVerification();
//                         },
//                         color: AppTheme.successColor,
//                         text: "Retry",
//                       ),
//                     ),
//                     const SizedBox(
//                       width: 20,
//                     ),
//                     SizedBox(
//                       width: 150,
//                       child: CustomFlatButton(
//                         onPressed: () => {exit(0)},
//                         color: Colors.red,
//                         text: "Exit",
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       }
//       if (e is SocketException) {
//         print("Socket exception: ${e.toString()}");
//         showSnackBar(context,
//             "Could not connect to the server. Please check your internet");
//       } else if (e is TimeoutException) {
//         showSnackBar(context, "Took too long. Please retry");
//         print("Timeout exception: ${e.toString()}");
//       } else {
//         print(" exception: ${e.toString()}");
//         showSnackBar(context,
//             "Could not connect to the server. Please check your connection and then retry. If it persists contact Nawiri Sacco.");
//       }
//     } finally {
//       client.close();
//     }
//     return null;
//   }
// }
import 'dart:async';
import 'dart:ui';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:another_flushbar/another_flushbar.dart';
import 'package:nawiriapp/core/components/custom_flushbar.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/auth/data/auth_repository.dart';
import 'package:nawiriapp/features/auth/presentation/otp_verification.dart';
import 'package:nawiriapp/features/auth/providers/auth_provider.dart';
import 'package:nawiriapp/features/auth/providers/idle_provider.dart';
import 'package:nawiriapp/helpers/custom_flat_button.dart';
import 'package:nawiriapp/helpers/custom_input.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/helpers/uppercase_formatter.dart';
import 'package:nawiriapp/main.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController unameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late AuthRepository authRepository;

  bool isLoading = false;
  bool rememberMe = false;
  DateTime? _lastBackPress;
  static const _doubleBackWindow = Duration(seconds: 2);


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = kIsWeb || size.width > 600;

    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();
        if (_lastBackPress != null &&
            now.difference(_lastBackPress!) < _doubleBackWindow) {
          SystemNavigator.pop();
          return false;
        }
        _lastBackPress = now;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Press back again to exit')),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          systemOverlayStyle: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
          ),
        ),
        extendBodyBehindAppBar: true,
        body: Center(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
          child: Container(
            width: MediaQuery.of(context).size.width,
            constraints: const BoxConstraints(maxWidth: 860),
            color: Colors.white,
            clipBehavior: Clip.none,
            child: isWide
                ? Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildLeftPanel(size)),
                Expanded(child: _buildRightPanel(size)),
              ],
            )
            : _buildRightPanelMobile(size),
          ),
        ),
        ),
      ),
    );
  }

  Widget _buildLeftPanel(Size size) {
    return Container(
      width:  MediaQuery.of(context).size.width * .28,
      decoration: const BoxDecoration(
        color: Color(0xFFCC1C2E), // Nawiri red
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Building photo — replace asset path with your actual image
          Opacity(
            opacity: 0.30,
            child: Image.asset(
              'assets/images/bridge_bg.png', // <-- your red-tinted building photo
              fit: BoxFit.cover,
            ),
          ),
          // Gradient overlay so text stays readable
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x00CC1C2E),
                  Color(0xDDCC1C2E),
                ],
              ),
            ),
          ),
          // Content
      SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: size.height,
              ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                // Logo
                Image.asset(
                  'assets/icons/nw_logo.png',
                  height: 72,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 300),
                // Tagline
                SizedBox(
                  width: double.infinity,
                  child: const Text(
                  'Pamoja Tunawiri.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
          ),
              ],
            ),
          ),
      ),
      ),
        ],
      ),
    );
  }

  Widget _buildRightPanel(Size size) {
    return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome back',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 6),

                  const Text(
                    'Please login to start loan origination process',
                    style: TextStyle(fontSize: 14, color: Color(0xFF888888)),
                  ),

                  const SizedBox(height: 36),

                  _fieldLabel('Username'),
                  const SizedBox(height: 6),
                  CustomInput(
                    controller: unameController,
                    inputHint: 'Enter your username',
                    inputHintColor: Colors.grey,
                    prefixIcon: const Icon(Icons.person_outline,
                        color: Color(0xFFAAAAAA), size: 20),
                    name: 'uname',
                  ),

                  const SizedBox(height: 20),

                  _fieldLabel('Password'),
                  const SizedBox(height: 6),
                  CustomInput(
                    controller: passwordController,
                    isPassword: true,
                    inputHintColor: Colors.grey,
                    prefixIcon: const Icon(Icons.lock_outline,
                        color: Color(0xFFAAAAAA), size: 20),
                    name: 'pword',
                    inputHint: 'Enter your password',
                  ),

                  const SizedBox(height: 24),

                  Center(
                    child: isLoading
                        ? const SizedBox(
                      width: 56,
                      height: 56,
                      child: CircularProgressIndicator(
                        color: Color(0xFFCC1C2E),
                        strokeWidth: 2.5,
                      ),
                    )
                        : GestureDetector(
                      onTap: () => _handleLogin(context),
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(
                            color: const Color(0xFFCC1C2E),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFCC1C2E).withOpacity(0.18),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: AppTheme.primaryColor,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
  }

  Widget _buildRightPanelMobile(Size size) {
    return SingleChildScrollView(
      child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
         Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(35, 130, 30, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset('assets/icons/nw_logo.png'),
              const SizedBox(height: 12),
              Center(
              child: AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Pamoja Tunawiri.',
                    textStyle: const TextStyle(
                      color: AppTheme.buttonColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                    speed: const Duration(milliseconds: 60),
                  ),
                ],
                totalRepeatCount: 1,
                displayFullTextOnTap: false,
                stopPauseOnTap: false,
              ),
              ),
            ],
          ),
        ),
         Container(
           width: double.infinity,
         child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Welcome back',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A))),
              const SizedBox(height: 4),
              const Text('Please login to start loan origination process',
                  style: TextStyle(fontSize: 13, color: Color(0xFF888888))),
              const SizedBox(height: 28),
              _fieldLabel('Username'),
              const SizedBox(height: 6),
              CustomInput(
                autofocus: true,
                controller: unameController,
                inputHint: 'Enter your username',
                inputHintColor: Colors.grey,
                prefixIcon: const Icon(Icons.person_outline,
                    color: Color(0xFFAAAAAA), size: 20),
                name: 'uname',

                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                  LengthLimitingTextInputFormatter(20),
                  UpperCaseTextFormatter(),
                ],
              ),
              const SizedBox(height: 18),
              _fieldLabel('Password'),
              const SizedBox(height: 6),
              CustomInput(
                controller: passwordController,
                isPassword: true,
                inputHintColor: Colors.grey,
                prefixIcon: const Icon(Icons.lock_outline,
                    color: Color(0xFFAAAAAA), size: 20),
                name: 'pword',
                inputHint: 'Enter your password',
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'[a-zA-Z0-9!@#$%^&*.]'),
                  ),
                  LengthLimitingTextInputFormatter(20),
                ],
              ),
              const SizedBox(height: 24),
              isLoading
                  ? const Center(
                  child: CircularProgressIndicator(
                      color: Color(0xFFCC1C2E), strokeWidth: 2.5))
                  : SizedBox(
                width: double.infinity,
                child: CustomFlatButton(
                  onPressed: () => _handleLogin(context),
                  color: AppTheme.primaryColor,
                  text: 'Login',
                ),
              ),
            ],
          ),
        ),
        ),
      ],
      ),
    );
  }

  Widget _fieldLabel(String label) {
    return RichText(
      text: TextSpan(
        text: label + ' ',
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFF333333)),
        children: const [
          TextSpan(text: '*', style: TextStyle(color: Color(0xFFCC1C2E))),
        ],
      ),
    );
  }

  Future<void> _handleLogin(BuildContext context) async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final username = unameController.text;
    final password = passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      FocusScope.of(context).unfocus();
      Flushbar(
        flushbarPosition: FlushbarPosition.TOP,
        flushbarStyle: FlushbarStyle.FLOATING,
        backgroundColor: AppTheme.buttonColor,
        margin: const EdgeInsets.all(8),
        borderRadius: BorderRadius.circular(8),
        title: "Validation check".toUpperCase(),
        titleColor: AppTheme.primaryColor,
        message: "Username and password cannot be empty.",
        duration: const Duration(seconds: 4),
        forwardAnimationCurve: Curves.decelerate,
        reverseAnimationCurve: Curves.easeOut,
      ).show(context);
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await authProvider.login(username, password);

      if (authProvider.errorMessage != null) {
        FlushbarWidget.show(
          context: context,
          title: "Login Failed",
          message: authProvider.errorMessage!,
          titleColor: AppTheme.primaryColor,
          backgroundColour: AppTheme.buttonColor,
        );
        return;
      }
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) =>
            OTPVerificationModal(
              onVerifyOTP: (otp) => authRepository.verifyOTP(username, otp),
              onVerified: () {
                final idleService = context.read<IdleService>();
                idleService.start(() {
                  navigatorKey.currentState?.pushNamedAndRemoveUntil(
                      '/login', (route) => false);
                });

                navigatorKey.currentState?.pushNamedAndRemoveUntil(
                    '/home', (route) => false);
              },
              onResendOTP: (username) {
                return authRepository.resendOTP(username);
              },

            ),
      );
    } catch (e) {
      FlushbarWidget.show(
        context: context,
        title: "Something went wrong",
        message: authProvider.errorMessage ?? "Unknown error",
        titleColor: AppTheme.primaryColor,
        backgroundColour: AppTheme.buttonColor,
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    authRepository = context.read<AuthProvider>().authRepository;
  }
// ─── Keep your existing startVerification() and
//     signInWithEmailAndPassword() methods here unchanged ───
}