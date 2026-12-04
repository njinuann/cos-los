// import 'dart:convert';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// import 'dart:io';
//
// import '../core/constants/Constants.dart';
// import '../core/encryption/encryption.dart';
// import '../core/utils/utils.dart';
//
// class AgentVerificationProvider extends ChangeNotifier {
//
//   /* Agent verification */
//   Future<void> verifyAgent() async {
//     //Get device Id and encrypt it
//     String? deviceId;
//
//     String tranId = DateTime.now().millisecondsSinceEpoch.toString();
//     if (kIsWeb) {
//       deviceId = "UE1A.230829.030";
//
//     }  else {
//       deviceId = getDeviceIdSync();
//     }
//     String? encryptedId = EICrypt.encrypt(deviceId!);
//     print("Encrypted id : $encryptedId");
//     var client = http.Client();
//     try {
//       var response = await client.post(Uri.parse(Constants.url),
//           headers: {"Content-Type": "application/json"},
//           body: jsonEncode({
//             Constants.OPERATION: Constants.IDENTIFY_AGENT,
//             Constants.TRAN_ID: tranId,
//             Constants.DEVICE_ID: encryptedId,
//             Constants.FIREBASE_DEVICE_TOKEN:  "0"
//           }));
//
//       if (response.statusCode == 200) {
//         // var decodedResponse =
//         //     jsonDecode(utf8.decode(response.bodyBytes)) as Map;
//         //var uri = Uri.parse(decodedResponse['uri'] as String);
//         print(response.body.toString());
//       } else {}
//     } on Exception catch (_, exce) {
//       print(exce);
//     } finally {
//       client.close();
//     }
//   }
// }
