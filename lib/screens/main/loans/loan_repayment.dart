import 'dart:async';
import 'dart:convert';
import 'dart:io';


import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/Constants.dart';
import '../../../core/encryption/encryption.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/utils/utils.dart';
import '../../../helpers/build_input_decoration.dart';
import '../../../helpers/custom_flat_button.dart';

class LoanRepaymentScreen extends StatefulWidget {
  Customer customer;

  LoanRepaymentScreen(this.customer, {super.key});

  @override
  State<LoanRepaymentScreen> createState() => _LoanRepaymentScreenState();
}

class _LoanRepaymentScreenState extends State<LoanRepaymentScreen> {
  var userName;
  late Timer _inactivityTimer;
  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 2), () {
      Navigator.of(context)
          .pushNamedAndRemoveUntil("/login", (route) => false);
    });
  }
  void _resetInactivityTimer() {
    _inactivityTimer.cancel();
    _startInactivityTimer();
  }

  Future<void> fetchUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('agent_name') ?? '';
    });
  }

  @override
  void initState() {
    fetchUser();
    _startInactivityTimer();
  }

  final _formKey2 = GlobalKey<FormBuilderState>();

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: Text(
              "Loan Repayment",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color.fromRGBO(0, 82, 180, 1),
                  fontSize: 18),
              textAlign: TextAlign.start,
            ),
            leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_sharp,
                    color: AppTheme.buttonColor)),
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: Colors.white,
              statusBarIconBrightness: Brightness.dark,
            )),
        body: GestureDetector(
          onTap: (){
            _resetInactivityTimer();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: widget.customer.loanAccounts.length,
                  itemBuilder: (BuildContext context, int index) => Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: InkWell(
                      onTap: () {
                        var formKey2 = GlobalKey<FormBuilderState>();

                        bool isLoading = false;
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
                                          'Repay Loan',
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
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 20),
                                    content: SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width * .8,
                                        child: FormBuilder(
                                          key: formKey2,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              const Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.only(left: 8),
                                                    child: Text(
                                                      "Loan ",
                                                      textAlign: TextAlign.start,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              FormBuilderTextField(
                      cursorColor: Colors.black,
                                                name: 'loan',
                                                readOnly: true,
                                                keyboardType: TextInputType.number,
                                                initialValue: widget.customer
                                                    .loanAccounts[index].accountName,
                                                decoration: buildInputDecoration(
                                                  context,
                                                  inputLabel: "",
                                                  inputHint: '',
                                                  backgroundColor:
                                                      const Color.fromRGBO(
                                                          253, 253, 255, 1),
                                                  borderColor: const Color.fromRGBO(
                                                      0, 0, 235, 0.11),
                                                ),
                                                validator:
                                                    FormBuilderValidators.compose([
                                                  FormBuilderValidators.required(
                                                      errorText:
                                                          "Please provide a value"),
                                                ]),
                                              ),
                                              const SizedBox(
                                                height: 20,
                                              ),
                                              const Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.only(left: 8),
                                                    child: Text(
                                                      "Phone number ",
                                                      textAlign: TextAlign.start,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.only(bottom: 3),
                                                    child: Text(
                                                      "*",
                                                      style: TextStyle(
                                                          color: Colors.red),
                                                      textAlign: TextAlign.start,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              FormBuilderTextField(
                      cursorColor: Colors.black,
                                                name: 'phone',
                                                keyboardType: TextInputType.number,
                                                readOnly: false,
                                                initialValue:
                                                    widget.customer.mobileNumber,
                                                decoration: buildInputDecoration(
                                                  context,
                                                  inputLabel: "",
                                                  inputHint: '',
                                                  backgroundColor:
                                                      const Color.fromRGBO(
                                                          253, 253, 255, 1),
                                                  borderColor: const Color.fromRGBO(
                                                      0, 0, 235, 0.11),
                                                ),
                                                validator:
                                                    FormBuilderValidators.compose([
                                                  FormBuilderValidators.required(
                                                      errorText:
                                                          "Please provide a value"),
                                                ]),
                                              ),
                                              const SizedBox(
                                                height: 40,
                                              ),
                                              const Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.only(left: 8),
                                                    child: Text(
                                                      "Amount to repay ",
                                                      textAlign: TextAlign.start,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.only(bottom: 3),
                                                    child: Text(
                                                      "*",
                                                      style: TextStyle(
                                                          color: Colors.red),
                                                      textAlign: TextAlign.start,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              FormBuilderTextField(
                      cursorColor: Colors.black,
                                                name: 'amount',
                                                keyboardType: TextInputType.number,
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 40),
                                                textAlign: TextAlign.center,
                                                inputFormatters: const [
                                                  //CurrencyInputFormatter()
                                                ],
                                                decoration: buildInputDecoration(
                                                  context,
                                                  inputLabel: "",
                                                  inputHint: '',
                                                  backgroundColor:
                                                      const Color.fromRGBO(
                                                          253, 253, 255, 1),
                                                  borderColor: const Color.fromRGBO(
                                                      0, 0, 235, 0.11),
                                                ),
                                                validator:
                                                    FormBuilderValidators.compose([
                                                  FormBuilderValidators.required(
                                                      errorText:
                                                          "Please provide a value"),
                                                ]),
                                              ),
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
                                                        width: 20,
                                                        height: 20,
                                                        child:
                                                            CircularProgressIndicator(
                                                          color: Colors.white,
                                                        ),
                                                      )
                                                    : Container(),
                                                onPressed: () async {
                                                  if (formKey2.currentState !=
                                                      null) {
                                                    formKey2.currentState!.save();
                                                    if (formKey2.currentState!
                                                        .validate()) {
                                                      var phone = formKey2
                                                          .currentState!
                                                          .value['phone'];
                                                      var amount = formKey2
                                                          .currentState!
                                                          .value['amount'];
                                                      FocusScope.of(context)
                                                          .unfocus();
                                                      setState(() {
                                                        isLoading = true;
                                                      });
                                                      print(
                                                          "Loan Repayment $phone $amount");

                                                      String? deviceId;

                                                      String tranId = DateTime.now().millisecondsSinceEpoch.toString();
                                                      if (kIsWeb) {
                                                        deviceId = "UE1A.230829.030";

                                                      }  else {
                                                        deviceId = getDeviceIdSync();
                                                      }
                                                      String? encryptedId =
                                                          EICrypt.encrypt(
                                                              deviceId!);
                                                      print(
                                                          "Encrypted id : $encryptedId");
                                                      var client = http.Client();

                                                      try {
                                                        var response = await client
                                                            .post(
                                                                Uri.parse(
                                                                    Constants.url),
                                                                headers: {
                                                                  "Content-Type":
                                                                      "application/json"
                                                                },
                                                                body: jsonEncode({
                                                                  Constants
                                                                          .OPERATION:
                                                                      Constants
                                                                          .DO_LOAN_REPAYMENT,
                                                                  Constants.TRAN_ID:
                                                                      tranId,
                                                                  Constants
                                                                          .DEVICE_ID:
                                                                      encryptedId,
                                                                  Constants
                                                                          .MOBILE_PHONE:
                                                                      phone,
                                                                  "TRAN_AMOUNT":
                                                                      EICrypt.encrypt(
                                                                          amount),
                                                                  Constants.ACCOUNT:
                                                                      EICrypt.encrypt(widget
                                                                          .customer
                                                                          .loanAccounts[
                                                                              index]
                                                                          .accountNumber),
                                                                  Constants
                                                                          .USERNAME:
                                                                      userName,
                                                                }))
                                                            .timeout(
                                                                const Duration(
                                                                    seconds: 155),
                                                                onTimeout: () {
                                                          print("timeout");
                                                          setState(() {
                                                            isLoading = false;
                                                          });
                                                          showDialog(
                                                            context: this.context,
                                                            barrierDismissible:
                                                                false,
                                                            builder: (context) =>
                                                                AlertDialog(
                                                              elevation: 6,
                                                              title: const Text(
                                                                'Connection Error',
                                                                textAlign: TextAlign
                                                                    .center,
                                                              ),
                                                              contentPadding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          45,
                                                                      vertical: 20),
                                                              content: Container(
                                                                child: const Text(
                                                                    "Please check your internet and retry"),
                                                              ),
                                                              actions: <Widget>[
                                                                Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          top: 15.0,
                                                                          bottom:
                                                                              30,
                                                                          right: 30,
                                                                          left: 30),
                                                                  child:
                                                                      CustomFlatButton(
                                                                          onPressed:
                                                                              () {
                                                                            Navigator.of(context)
                                                                                .pop();
                                                                          },
                                                                          color: AppTheme
                                                                              .buttonColor,
                                                                          text:
                                                                              "Retry"),
                                                                )
                                                              ],
                                                            ),
                                                          );
                                                          throw Exception(
                                                              "Internet error");
                                                        });

                                                        // print("Response ${response.body}");
                                                        if (response.statusCode !=
                                                            200) {
                                                          //return false;
                                                          print(response.body
                                                              .toString());
                                                          //var decodedResponse = jsonDecode(utf8.decode(response.bodyBytes)) as Map;

                                                          setState(() {
                                                            isLoading = false;
                                                          });
                                                          showDialog(
                                                            context: this.context,
                                                            barrierDismissible:
                                                                false,
                                                            builder: (context) =>
                                                                AlertDialog(
                                                              elevation: 6,
                                                              title: const Text(
                                                                'Error',
                                                                textAlign: TextAlign
                                                                    .center,
                                                              ),
                                                              contentPadding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          45,
                                                                      vertical: 20),
                                                              content: Container(
                                                                child: const Text(
                                                                    "Error performing action. Please retry."),
                                                              ),
                                                              actions: <Widget>[
                                                                Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          top: 15.0,
                                                                          bottom:
                                                                              30,
                                                                          right: 30,
                                                                          left: 30),
                                                                  child:
                                                                      CustomFlatButton(
                                                                          onPressed:
                                                                              () {
                                                                            setState(
                                                                                () {
                                                                              _isLoading =
                                                                                  false;
                                                                            });
                                                                            Navigator.of(context)
                                                                                .pop();
                                                                          },
                                                                          color: AppTheme
                                                                              .buttonColor,
                                                                          text:
                                                                              "Retry"),
                                                                )
                                                              ],
                                                            ),
                                                          );
                                                        } else {
                                                          var decodedResponse =
                                                              jsonDecode(utf8.decode(
                                                                      response
                                                                          .bodyBytes))
                                                                  as Map;
                                                          var responseCode =
                                                              decodedResponse[
                                                                      'RESPONSE_CODE']
                                                                  as String;
                                                          //var timeoutPeriod = decodedResponse['AUTO_LOG_OUT_PERIOD_MS_STR'] as String;

                                                          print(
                                                              "Response code : $decodedResponse");

                                                          setState(() {
                                                            isLoading = false;
                                                          });
                                                          if (responseCode ==
                                                              Constants
                                                                  .XAPI_APPROVED) {
                                                            showDialog(
                                                              context: this.context,
                                                              barrierDismissible:
                                                                  false,
                                                              builder: (context) =>
                                                                  AlertDialog(
                                                                elevation: 6,
                                                                title: const Text(
                                                                  'Success',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                                contentPadding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            45,
                                                                        vertical:
                                                                            20),
                                                                actions: <Widget>[
                                                                  Padding(
                                                                    padding: const EdgeInsets
                                                                        .only(
                                                                        top: 15.0,
                                                                        bottom: 30,
                                                                        right: 30,
                                                                        left: 30),
                                                                    child:
                                                                        CustomFlatButton(
                                                                            onPressed:
                                                                                () {
                                                                              Navigator.of(context)
                                                                                  .pushNamed("/home");
                                                                            },
                                                                            color: AppTheme
                                                                                .buttonColor,
                                                                            text:
                                                                                "Continue"),
                                                                  )
                                                                ],
                                                              ),
                                                            );
                                                          } else if (responseCode ==
                                                              "02") {
                                                            setState(() {
                                                              isLoading = false;
                                                            });
                                                            showDialog(
                                                              context: context,
                                                              barrierDismissible:
                                                                  false,
                                                              builder: (context) =>
                                                                  AlertDialog(
                                                                elevation: 6,
                                                                title: const Text(
                                                                  'Success',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                                contentPadding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            45,
                                                                        vertical:
                                                                            20),
                                                                content: SizedBox(
                                                                  width: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      .6,
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Text(
                                                                        decodedResponse[
                                                                                'RESPONSE_MSG']
                                                                            as String,
                                                                      ),
                                                                      const SizedBox(
                                                                        height: 10,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                actions: <Widget>[
                                                                  Padding(
                                                                    padding: const EdgeInsets
                                                                        .only(
                                                                        top: 15.0,
                                                                        bottom: 30,
                                                                        right: 30,
                                                                        left: 30),
                                                                    child: CustomFlatButton(
                                                                        onPressed:
                                                                            () => {
                                                                                  Navigator.of(context).pushNamed("/home")
                                                                                },
                                                                        color: AppTheme
                                                                            .buttonColor,
                                                                        text:
                                                                            "Continue to Home"),
                                                                  )
                                                                ],
                                                              ),
                                                            );
                                                          } else {
                                                            showDialog(
                                                              context: context,
                                                              barrierDismissible:
                                                                  false,
                                                              builder: (context) =>
                                                                  AlertDialog(
                                                                elevation: 6,
                                                                title: const Text(
                                                                  'Error',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                                contentPadding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            45,
                                                                        vertical:
                                                                            20),
                                                                content: SizedBox(
                                                                  width: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      .6,
                                                                  child: Column(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Text(
                                                                        decodedResponse[
                                                                                'RESPONSE_MSG']
                                                                            as String,
                                                                      ),
                                                                      const SizedBox(
                                                                        height: 10,
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                actions: <Widget>[
                                                                  Padding(
                                                                    padding: const EdgeInsets
                                                                        .only(
                                                                        top: 15.0,
                                                                        bottom: 30,
                                                                        right: 30,
                                                                        left: 30),
                                                                    child: CustomFlatButton(
                                                                        onPressed:
                                                                            () => {
                                                                                  Navigator.of(context).pop()
                                                                                },
                                                                        color: AppTheme
                                                                            .buttonColor,
                                                                        text:
                                                                            "Retry"),
                                                                  )
                                                                ],
                                                              ),
                                                            );
                                                          }
                                                        }

                                                        print(response.body
                                                            .toString());
                                                        //return false;
                                                      } on Exception catch (_, exce) {
                                                        print(exce);
                                                        throw Exception(exce);
                                                      } finally {
                                                        client.close();
                                                      }
                                                      setState(() {
                                                        _isLoading = false;
                                                      });

                                                      // Close the bottom sheet dialog
                                                    }
                                                  }
                                                },
                                                color: AppTheme.buttonColor,
                                                text: "Pay Now",
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      // showEmptyCustomerList?Padding(
                                      //   padding: const EdgeInsets.all(10.0),
                                      //   child: Column(
                                      //     mainAxisSize: MainAxisSize.min,
                                      //     children: [
                                      //       ListTile(
                                      //         title: const Text("No customer found using the above search criteria"),
                                      //         visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                                      //         dense: false,
                                      //         contentPadding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                                      //         shape: RoundedRectangleBorder(
                                      //           borderRadius: BorderRadius.circular(8),
                                      //           side: const BorderSide(
                                      //             color: Color.fromRGBO(0, 0, 235, 0.11),
                                      //           ),
                                      //         ),
                                      //
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ) : Container()
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                      child: ListTile(
                        leading: const Icon(
                          Icons.monetization_on_outlined,
                          size: 45,
                        ),
                        title: Text(widget.customer.loanAccounts[index].accountName),
                        subtitle: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                "Account: ${widget.customer.loanAccounts[index].accountNumber}"),
                            Text("Pay Off Balance: ${widget.customer.loanAccounts[index].payOffBalance}"),
                          ],
                        ),
                        visualDensity:
                            const VisualDensity(horizontal: -4, vertical: -4),
                        dense: false,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: const BorderSide(
                            color: Color.fromRGBO(0, 0, 235, 0.11),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
