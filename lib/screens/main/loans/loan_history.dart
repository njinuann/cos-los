import 'dart:async';
import 'dart:convert';
import 'dart:io';


import 'package:nawiriapp/core/models/customer_history_params.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/Constants.dart';
import '../../../core/encryption/encryption.dart';
import '../../../core/models/transaction.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/utils/utils.dart';
import '../../../helpers/build_input_decoration.dart';
import '../../../helpers/custom_flat_button.dart';
import '../../../helpers/number_formatter.dart';

class LoanHistoryScreen extends StatefulWidget {
  CustomerHistoryParams customerHistoryParams;

  LoanHistoryScreen(this.customerHistoryParams, {super.key});

  @override
  State<LoanHistoryScreen> createState() => _LoanHistoryScreenState();
}

class _LoanHistoryScreenState extends State<LoanHistoryScreen> {
  final GlobalKey<FormBuilderState> _formKey = GlobalKey<FormBuilderState>();
  List<Transaction> transactions = [];
  bool isloading = true;
  var userName;
  bool showLoanBalance = true;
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


  /*This is The function to Format Financial*/



  @override
  void initState() {
    fetchUser();
    print('Account number ${widget.customerHistoryParams.loanAccount.accountNumber}');
    fetchLoanHistory(widget.customerHistoryParams.loanAccount.accountNumber).then((value) {
      print("Transactions ${value.length}");
      setState(() {
        transactions = value;
        isloading = false;
      });
    });

    _startInactivityTimer();
  }
  String filter = '';

  List<Transaction> get filteredTransactions {
    return transactions.where((item) => item.journal_id.contains(filter)).toList();
  }

  var formKey2 = GlobalKey<FormBuilderState>();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    print("Transactions ${transactions.length}");
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        title: Padding(
          padding: EdgeInsets.only(
              left: kIsWeb ? MediaQuery.of(context).size.width * .07 : 8.0),
          child: const Text(
            "Loan History",
          ),
        ),
        foregroundColor: Colors.white,
        backgroundColor: AppTheme.buttonColor,
        automaticallyImplyLeading: true,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: AppTheme.buttonColor,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      body: GestureDetector(
        onTap: (){
          _resetInactivityTimer();
        },
        child: ListView(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                showLoanBalance? Container(
                  width: MediaQuery.of(context).size.width,
                  color: AppTheme.buttonColor,
                  padding: EdgeInsets.symmetric(
                      horizontal:
                      kIsWeb ? MediaQuery.of(context).size.width * .12 : 20,
                      vertical: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    "Product Name: ",
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18),
                                  ),
                                  Text(
                                    widget.customerHistoryParams.loanAccount.accountName,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16),
                                  ),
                                ],
                              )),
                          Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    "Approved Loan:",
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18),
                                  ),
                                  Text(
                                    NumberFormatter.formatFinancial(double.parse(widget.customerHistoryParams.loanAccount.approvedAmount))
                                    
                                    ,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 24),
                                  ),
                                ],
                              ))
                        ],
                      ),
                      /*const Text(
                        "Product name",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      Text(
                        widget.customerHistoryParams.loanAccount.name,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 18),
                      ),
                      const SizedBox(
                        height: 10,
                      ),*/
                      const Text(
                        "Pay off balance",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                      Text(
                        NumberFormatter.formatFinancial(double.parse(widget.customerHistoryParams.loanAccount.payOffBalance)),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        "Account number",
                        style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                            fontSize: 18),
                      ),
                      Text(
                        widget.customerHistoryParams.loanAccount.accountNumber,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 18),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    "Start date: ",
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18),
                                  ),
                                  Text(
                                    widget.customerHistoryParams.loanAccount.startDate,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16),
                                  ),
                                ],
                              )),
                          Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    "Maturity date:",
                                    style: TextStyle(
                                        color: Colors.white70,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18),
                                  ),
                                  Text(
                                    widget.customerHistoryParams.loanAccount.maturityDate,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16),
                                  ),
                                ],
                              ))
                        ],
                      ),
                      widget.customerHistoryParams.loanAccount.payOffBalance != 0 ? Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20.0),
                              child: CustomFlatButton(
                                onPressed: () async {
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
                                                          initialValue: widget.customerHistoryParams.loanAccount.accountName,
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
                                                          "",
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
                                                                        EICrypt.encrypt(widget.customerHistoryParams.loanAccount.accountNumber),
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
                                                                                            isLoading =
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
                                                                  isLoading = false;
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
                                color: Color.fromRGBO(236, 107, 6, 1),
                                text: "Pay Now",
                              ),
                            ),
                          ),
                        ],
                      ) : Container(),
                    ],
                  ),
                ) : Container(),
                Container(
                  color: Colors.white,
                  child: Padding(
                    padding: kIsWeb
                        ? EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.width * 0.23)
                        : const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left:8.0, right: 8.0),
                          child: const Text(
                            "Recent Transactions",
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        isloading
                            ? const Center(
                                child: SizedBox(
                                  height: 30,
                                  width: 30,
                                  child: CircularProgressIndicator(
                                    color: AppTheme.primaryColor,
                                    strokeWidth: 2.0,
                                  ),
                                ),
                              )
                            :  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.min,

                                        children: [
                                          const Row(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(left: 8),
                                                child: Text(
                                                  "Transaction id ",
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(bottom: 3),
                                                child: Text(
                                                  "",
                                                  style: TextStyle(color: Colors.red),
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 4),
                                          TextField(
                                            onTap: (){
                                              setState(() {
                                                showLoanBalance = false;
                                              });
                                            },
                                            onEditingComplete: (){
                                              setState(() {
                                                showLoanBalance = true;
                                              });
                                            },
                                            decoration: buildInputDecoration(context,
                                              inputLabel: "",
                                              inputHint: '',
                                              inputHintColor: Colors.grey,
                                              backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
                                              borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                                            ),

                                            onChanged: (value) {
                                              setState(() {
                                                filter = value;
                                              });
                                            },
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Column(
                                        children: [
                                          filteredTransactions.isNotEmpty
                                              ?ListView.builder(
                                            shrinkWrap: true,
                                            // scrollDirection: Axis.vertical,
                                            reverse: true,
                                            itemCount: filteredTransactions.length,
                                            itemBuilder: (BuildContext context,
                                                    int index) =>
                                                ListTile(
                                              leading: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white70,
                                                  border: Border.all(
                                                    color: const Color.fromRGBO(
                                                        0, 0, 235, 0.09),
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8.0),
                                                ),
                                                child: const Padding(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: Image(
                                                    image: AssetImage(
                                                        'assets/icons/loan_services/success.png'),
                                                    width: 30,
                                                    height: 45,
                                                  ),
                                                ),
                                              ),
                                              // title: Text(filteredTransactions[index]
                                              //     .description),
                                                  title: Text("${filteredTransactions[index]
                                                          .journal_id} - ${filteredTransactions[index]
                                                      .description}"),
                                              subtitle: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                      filteredTransactions[index].date),
                                                ],
                                              ),
                                              trailing: Text(
                                                  "Ksh. ${filteredTransactions[index].amount}"),
                                              visualDensity: const VisualDensity(
                                                  horizontal: -4, vertical: -4),
                                              dense: false,
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 3,
                                                      horizontal: 10),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                side: const BorderSide(
                                                  color: Color.fromRGBO(
                                                      0, 0, 235, 0.11),
                                                ),
                                              ),
                                            ),
                                          ) : const Column(
                                            children: [
                                              SizedBox(
                                                height: 50,
                                              ),
                                              Center(
                                                  child: Text(
                                                    "No transactions recorded",
                                                  )),
                                            ],
                                          )
                                        ],
                                      )
                                    ],
                                  )

                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
