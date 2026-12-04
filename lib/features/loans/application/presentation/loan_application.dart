import 'dart:async';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/components/custom_flushbar.dart';
import 'package:nawiriapp/features/customer/models/account.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/loans/application/models/application_dropdows.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/simulation/models/simulation_request.dart';
import 'package:nawiriapp/features/loans/simulation/presentation/loan_simulation_screen.dart';
import 'package:nawiriapp/features/loans/simulation/provider/simulation_provider.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:provider/provider.dart';
import 'package:time_picker_spinner_pop_up/time_picker_spinner_pop_up.dart';
import '../../../../core/components/custom_button.dart';
import '../../../../core/components/custom_input_field.dart';
import '../../../documents/presentation/document_upload.dart';
import '../../../products/model/loan_product.dart';
import '../../../../core/themes/app_theme.dart';
import '../../../../helpers/build_input_decoration.dart';
import '../../../stepper/loan_steps.dart';

class LoanApplicationScreen extends StatefulWidget {
  final LoanJourney journey;

  LoanApplicationScreen({required this.journey ,super.key});

  @override
  State<LoanApplicationScreen> createState() => _LoanApplicationScreenState();
}

class _LoanApplicationScreenState extends State<LoanApplicationScreen> {

  String get currencySymbol => "KES ";
  final _formKey2 = GlobalKey<FormBuilderState>();
  TextEditingController termCodeController = TextEditingController();
  TextEditingController termValueController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  SingleSelectController<String?> purposeOfCreditController = SingleSelectController<String?>(null);
  SingleSelectController<String?> disbursementAcctController = SingleSelectController<String?>(null);
  TextEditingController repaymentDaysController = TextEditingController();
  String startDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String endDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String rawTermCode = '';

  Account? selectedDisbursementAccount;
  Customer? selectedCustomer;
  double? maxAmount;
  LoanProduct? selectedLoanProduct;
  ApplicationDropdowns? dropDownData;
  DropdownOption? selectedPurpose;

  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _initialize();

    termCodeController.addListener(_calculateEndDate);
    termValueController.addListener(_calculateEndDate);
  }

  @override
  void dispose() {
    termCodeController.removeListener(_calculateEndDate);
    termValueController.removeListener(_calculateEndDate);

    termCodeController.dispose();
    termValueController.dispose();

    super.dispose();
  }

  Future<void> _initialize() async {
    final provider = context.read<ApplicationProvider>();
    final dropdowns = provider.dropdowns;
    final product = context.read<ProductProvider>().selectedLoanProduct;
    final customer = context.read<CustomerProvider>().selectedCustomer;
    final application = provider.application;

    setState(() {
      dropDownData = dropdowns;
      selectedLoanProduct = product;
      selectedCustomer = customer;

      if (product != null) {
        maxAmount = double.tryParse(product.maximumLoanAmount);
      }

      final termCode = application.termCode ?? product?.termCode;
      if (termCode != null) {
        rawTermCode = termCode;
        termCodeController.text = resolveTermCode(termCode);
      }

      termValueController.text =
          application.termValue ?? product?.termValue ?? '';

      if (application.amount != null) {
        amountController.text = application.amount!
            .toStringAsFixed(0);
      }

      if (customer != null && customer.depositAccounts.isNotEmpty) {
        selectedDisbursementAccount = application.disbursementAcct ?? customer.depositAccounts.first;
        disbursementAcctController.value =
            selectedDisbursementAccount?.accountNumber ?? '';
      }

      if (application.purposeOfCredit != null) {
        selectedPurpose = application.purposeOfCredit;
        purposeOfCreditController.value =
            application.purposeOfCredit!.description;
      }
    });
    _isInitializing = false;
  }

  String resolveTermCode(String code) {
    switch (code) {
      case 'M':
        return 'Month(s)';
      case 'D':
        return 'Day(s)';
      case 'W':
        return 'Week(s)';
      case 'Y':
        return 'Year(s)';
      default:
        return code;
    }
  }

  Future<void> _handleContinue() async {
    final provider = context.read<ApplicationProvider>();
    final product = context.read<ProductProvider>().selectedLoanProduct!;

    provider.application.customer = selectedCustomer;
    provider.application.termCode = product.termCode;
    provider.application.termValue = termValueController.text;
    provider.application.purposeOfCredit = selectedPurpose;
    provider.application.amount = double.tryParse(amountController.text.replaceAll(',', ''));
    provider.application.disbursementAcct = selectedDisbursementAccount;

    provider.application.interestRate = product.interestRate;
    provider.application.numberOfPayments = termValueController.text;
    provider.application.firstPaymentDate = _calculateFirstPaymentDate();
    provider.application.simulationRequest = SimulationRequest(customerNo: selectedCustomer!.customerNo, productId: selectedLoanProduct!.productId, loanAmount: provider.application.amount, interestRate: product.interestRate, repayFrequencyValue: "1", repayFrequencyCode:provider.application.termCode, termValue: provider.application.termValue, termCode:  provider.application.termCode);

    if(widget.journey == LoanJourney.application) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) => DocumentUpload(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    }else if(widget.journey == LoanJourney.simulation){
      print('simulation request ${provider.application.simulationRequest}');
      final simulationProvider = context.read<SimulationProvider>();

      try {
        await simulationProvider.queryLoanSimulation(provider.application.simulationRequest!);

        if(simulationProvider.errorMessage != null){
          FlushbarWidget.show(
            context: context,
            title: "simulation Failed",
            message: simulationProvider.errorMessage!,
            titleColor: AppTheme.primaryColor,
            backgroundColour: AppTheme.buttonColor,
          );
          return;
        }
      } catch (e) {
        FlushbarWidget.show(
          context: context,
          title: "Something went wrong",
          message: simulationProvider.errorMessage ?? "Unknown error",
          titleColor: AppTheme.primaryColor,
          backgroundColour: AppTheme.buttonColor,
        );
      }

      if (!mounted) return;

      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __)  => LoanSimulationScreen(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    }
  }

  bool _shouldShowButton() {
    if (widget.journey == LoanJourney.application) {
      return purposeOfCreditController != null &&
          disbursementAcctController != null && termValueController != null &&
          termCodeController != null && amountController != null;
    }else {
      return startDate!=null && endDate != null && termValueController != null &&
          termCodeController != null && amountController != null;
    }
  }

  String _getButtonLabel() {
    return "Proceed";
  }

  void _calculateEndDate() {
    final start = DateFormat('dd/MM/yyyy').parse(startDate);

    final value = int.tryParse(termValueController.text);

    if (value == null) return;

    DateTime end = start;

    switch (rawTermCode) {
      case 'D':
        end = start.add(Duration(days: value));
        break;

      case 'W':
        end = start.add(Duration(days: value * 7));
        break;

      case 'M':
        end = DateTime(
          start.year,
          start.month + value,
          start.day,
        );
        break;

      case 'Y':
        end = DateTime(
          start.year + value,
          start.month,
          start.day,
        );
        break;
    }

    setState(() {
      endDate = DateFormat('dd/MM/yyyy').format(end);
    });
  }

  DateTime _addTerm(DateTime date, int value, String code) {
    switch (code) {
      case 'D':
        return date.add(Duration(days: value));

      case 'W':
        return date.add(Duration(days: value * 7));

      case 'M':
        return DateTime(
          date.year,
          date.month + value,
          date.day,
        );

      case 'Y':
        return DateTime(
          date.year + value,
          date.month,
          date.day,
        );

      default:
        return date;
    }
  }

  String _calculateFirstPaymentDate() {
    final start = DateTime.now();
    final firstPayment = _addTerm(start,1, termCodeController.text);
    return DateFormat('dd/MM/yyyy').format(firstPayment);
  }

  void _showExitConfirmation(BuildContext context) {
     Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    if (_isInitializing || dropDownData == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        _showExitConfirmation(context);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
            backgroundColor: AppTheme.primaryColor,
            elevation: 0,
            title: Text(
              widget.journey == LoanJourney.application ? "Loan Application" : "Loan Eligibility",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppTheme.wvWhite,
                  fontSize: 18),
              textAlign: TextAlign.start,
            ),
            leading: IconButton(
                onPressed: () => _showExitConfirmation(context),
                icon: const Icon(Icons.arrow_back_sharp,
                    color: AppTheme.wvWhite)),
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: AppTheme.primaryColor,
              statusBarIconBrightness: Brightness.dark,
            )),
        body: SafeArea(
          child: Column(
              children: [
              const SizedBox(height: 10),
          LoanStepper(journey:widget.journey,currentStep: LoanStep.amount),
          const SizedBox(height: 10),
          Expanded(child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                child: FormBuilder(
                  key: _formKey2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /* term code */
                      Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 8),
                                  child: Text(
                                    "Term Code ",
                                    style: TextStyle(color: Colors.black),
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
                            const SizedBox(height: 4),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                border: Border.all(
                                  color: const Color.fromRGBO(0, 0, 235, 0.11),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: FormBuilderTextField(
                                readOnly: true,
                                cursorColor: Colors.black,
                                name: 'term_code',
                                controller: termCodeController,
                                decoration: buildInputDecoration(
                                  context,
                                  inputLabel: "",
                                  inputHint: '',
                                  backgroundColor:
                                      const Color.fromRGBO(253, 253, 255, 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 4),
                      /* term value */
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Text(
                                  "Term Value ",
                                  style: TextStyle(color: Colors.black),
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
                          const SizedBox(height: 4),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color.fromRGBO(0, 0, 235, 0.11),
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: FormBuilderTextField(
                              cursorColor: Colors.black,
                              name: 'term_value',
                              controller: termValueController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(3),
                              ],
                              decoration: buildInputDecoration(
                                context,
                                inputLabel: "",
                                inputHint: '',
                                backgroundColor:
                                const Color.fromRGBO(253, 253, 255, 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      /*Amount*/
                      Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                        const Row(
                        children:[
                            Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Text(
                                "Enter Amount ",
                                style: TextStyle(color: Colors.black),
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
                            const SizedBox(height: 4),
                            FormBuilderTextField(
                              cursorColor: Colors.black,
                              name: 'amount',
                              controller: amountController,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(color: Colors.black),
                              textAlign: TextAlign.start,
                              inputFormatters: [
                                CurrencyInputFormatter()
                              ],
                              decoration: buildInputDecoration(
                                context,
                                inputLabel: "",
                                inputHint: '',
                                backgroundColor:
                                    const Color.fromRGBO(253, 253, 255, 1),
                                borderColor:
                                    const Color.fromRGBO(0, 0, 235, 0.11),
                                prefixText: currencySymbol,
                              ),
                              validator: FormBuilderValidators.compose([
                                FormBuilderValidators.required(),
                                FormBuilderValidators.numeric(),
                                FormBuilderValidators.max(
                                  maxAmount ?? 0,
                                  errorText: 'Maximum loan amount is ${maxAmount}',
                                ),
                              ]),
                            ),
                          ],
                         ),
                      const SizedBox(height: 4),
                      /* purpose of credit */
                      if (widget.journey == LoanJourney.application)
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Text(
                                  "Purpose of Credit ",
                                  style: TextStyle(color: Colors.black),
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
                          const SizedBox(height: 4),
                          if (selectedLoanProduct != null && selectedLoanProduct!.purposeOfCredit.isNotEmpty)
                          CustomDropdown.search(
                            hintText: "Select Purpose of Credit",
                            items: selectedLoanProduct!.purposeOfCredit
                                .map((e) => e.description)
                                .toList(),
                            controller: purposeOfCreditController,
                            decoration: CustomDropdownDecoration(
                              closedBorder: Border.all(
                                color: const Color.fromRGBO(0, 0, 235, 0.11),
                                width: 1.0,
                              ),
                              closedBorderRadius: BorderRadius.circular(8.0),
                              headerStyle: const TextStyle(
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please select Purpose of Credit";
                              }
                              return null;
                            },
                            onChanged: (value) {
                              if (value != null) {
                                selectedPurpose = selectedLoanProduct!.purposeOfCredit.firstWhere(
                                      (e) => e.description == value,
                                );
                              }
                            },
                          )
                          else
                            const SizedBox.shrink(),
                        ],
                      ),
                      if (widget.journey == LoanJourney.application)
                      const SizedBox(height: 4),
                      /* disbursement account */
                      if (widget.journey == LoanJourney.application)
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 8),
                                child: Text(
                                  "Disbursement Account ",
                                  style: TextStyle(color: Colors.black),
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
                          const SizedBox(height: 4),
                          if (selectedCustomer!.depositAccounts != null && selectedCustomer!.depositAccounts.isNotEmpty)
                          CustomDropdown.search(
                            hintText: "Select Disbursement Account",
                            items: selectedCustomer!.depositAccounts
                                .map((e) => e.accountNumber)
                                .toList(),
                            controller: disbursementAcctController,
                            decoration: CustomDropdownDecoration(
                              closedBorder: Border.all(
                                color: const Color.fromRGBO(0, 0, 235, 0.11),
                                width: 1.0,
                              ),
                              closedBorderRadius: BorderRadius.circular(8.0),
                              headerStyle: const TextStyle(
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please select Disbursement Account";
                              }
                              return null;
                            }, onChanged: (String? p1) {  },
                          )
                        ],
                      ),
                      if (widget.journey == LoanJourney.application)
                      const SizedBox(height: 4),
                      /* START DATE */
                      if (widget.journey == LoanJourney.simulation)
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 8),
                                  child: Text(
                                    "Start Date ",
                                    style: TextStyle(color: Colors.black),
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
                            const SizedBox(height: 4),
                            TimePickerSpinnerPopUp(
                              barrierColor: Colors.black54,
                              mode: CupertinoDatePickerMode.date,
                              minTime: DateTime.now()
                                  .subtract(const Duration(days: 25550)),
                              maxTime:
                              DateTime.now().add(const Duration(days: 365)),
                              minuteInterval: 1,
                              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                              cancelText: 'Cancel',
                              confirmText: 'OK',
                              pressType: PressType.singlePress,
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
                                          borderRadius: BorderRadius.circular(8.0),
                                        ),
                                        child: Text(
                                          startDate,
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
                                setState(() {
                                  startDate = DateFormat('dd/MM/yyyy').format(dateTime);
                                });
                                _calculateEndDate();
                              },
                            )
                          ],
                        ),
                      if (widget.journey == LoanJourney.simulation)
                        const SizedBox(height: 4),
                      /* END DATE */
                      if (widget.journey == LoanJourney.simulation)
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: 8),
                                  child: Text(
                                    "End Date ",
                                    style: TextStyle(color: Colors.black),
                                    textAlign: TextAlign.start,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            TimePickerSpinnerPopUp(
                              enable: false,
                              barrierColor: Colors.black54,
                              mode: CupertinoDatePickerMode.date,
                              minTime: DateTime.now()
                                  .subtract(const Duration(days: 25550)),
                              maxTime:
                              DateTime.now().add(const Duration(days: 365)),
                              minuteInterval: 1,
                              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                              cancelText: 'Cancel',
                              confirmText: 'OK',
                              pressType: PressType.singlePress,
                              timeWidgetBuilder: (dateTime) {
                                return Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 15, horizontal: 20),
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade200,
                                          border: Border.all(
                                            color: const Color.fromRGBO(
                                                0, 0, 235, 0.11),
                                            width: 1.0,
                                          ),
                                          borderRadius: BorderRadius.circular(8.0),
                                        ),
                                        child: Text(
                                          endDate,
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
                                setState(() {
                                  endDate = DateFormat('dd/MM/yyyy').format(dateTime);
                                });
                              },
                            ),
                          ],
                        ),
                      const SizedBox(height: 20),
                      if (_shouldShowButton())

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: MediaQuery.of(context).size.width * 0.05,
                          ),
                          child: CustomButton(
                            label: _getButtonLabel(),
                            onPressed: _handleContinue,
                          ),
                        ),
                            const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ),],
          ),
        ),
      ),
    );
  }
}
