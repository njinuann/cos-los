import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/features/customer/presentation/customer_applications_screen.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/customer/models/customer.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/collateral/presentation/collateral_info.dart';
import 'package:nawiriapp/features/loans/enquiry/presentation/loan_enquiry.dart';
import 'package:nawiriapp/features/loans/tracking/presentation/loan_timeline_screen.dart';
import 'package:nawiriapp/features/loans/tracking/provider/tracking_provider.dart';
import 'package:nawiriapp/features/products/presentation/select_credit.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:nawiriapp/helpers/custom_flat_button.dart';
import 'package:provider/provider.dart';

class SearchCustomerModal extends StatefulWidget {
  final LoanJourney journey;

  const SearchCustomerModal({super.key, required this.journey});

  static Future<void> show(BuildContext context, LoanJourney journey) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => SearchCustomerModal(journey: journey),
    );
  }

  @override
  State<SearchCustomerModal> createState() => _SearchCustomerModalState();
}

class _SearchCustomerModalState extends State<SearchCustomerModal> {
  final _formKey = GlobalKey<FormBuilderState>();

  final List<String> _searchOptions = const [
    "Customer No/Id Number",
  ];

  late final SingleSelectController<String?> _searchCtrl;
  String? _selectedSearchType = "Customer/Id Number";
  String _searchTerm = "";
  bool _isLoading = false;
  bool _showCustomer = false;
  bool _showEmptyCustomerList = false;
  Customer? _foundCustomer;

  @override
  void initState() {
    super.initState();
    _selectedSearchType = _searchOptions[0];
    _searchCtrl = SingleSelectController<String?>(_selectedSearchType);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSearchPressed() async {
    if (_formKey.currentState == null) return;
    _formKey.currentState!.save();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    _searchTerm = _formKey.currentState!.value['number'];
    FocusScope.of(context).unfocus();

    try {
      final results =
          await context.read<CustomerProvider>().queryCustomer(_searchTerm);

      if (!mounted) return;
      setState(() {
        _isLoading = false;
        if (results!.isEmpty) {
          _showCustomer = false;
          _showEmptyCustomerList = true;
        } else {
          _showCustomer = true;
          _showEmptyCustomerList = false;
          _foundCustomer = results[0];
        }
      });
    } catch (exce) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      print("execepion occured ,$exce");
      _showErrorDialog('An Error Occurred');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        child: AlertDialog(
          title: const Text('Error', textAlign: TextAlign.center),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 45, vertical: 20),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * .55,
            child: Text(message),
          ),
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 150,
                    child: CustomFlatButton(
                      onPressed: () => Navigator.of(context).pop(),
                      color: AppTheme.buttonColor,
                      text: "Retry",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onFoundCustomerTapped() {
    final customer = _foundCustomer;
    if (customer == null) return;

    if (customer.status != 'A') {
      _showErrorDialog('Only active customers can proceed.');
      return;
    }else if(customer.depositAccounts.isEmpty) {
      _showErrorDialog('Customer has no deposit Accounts');
      return;
    } else if (!customer.depositAccounts.any((account) => account.status == 'A')) {
      _showErrorDialog('Customer has no active deposit Accounts');
      return;
    }
    final customerProvider = context.read<CustomerProvider>();
    final provider = context.read<ApplicationProvider>();

    customerProvider.selectCustomer(customer);
    provider.application.customer = customer;

    /* loan enquiry */
    if (widget.journey == LoanJourney.enquiry) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) =>
              LoanEnquiryScreen(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
      /* loan simulation */
    } else if (widget.journey == LoanJourney.simulation) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) =>
              SelectCredit(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
      /* loan creation */
    } else if (widget.journey == LoanJourney.application) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) =>
              SelectCredit(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    } else if (widget.journey == LoanJourney.tracking) {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, animation, __) => CustomerApplicationListScreen(title: "Customer Loan Applications", journey: widget.journey,customerNo: customer.customerNo,),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
          ),
        );
    }else if (widget.journey == LoanJourney.document) {
      customerProvider.queryCustomerApplications(customer.customerNo);
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) => CustomerApplicationListScreen(title: "Customer Loan Documents", journey: widget.journey,customerNo: customer.customerNo,),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    }
    else if (widget.journey == LoanJourney.collateral) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) => CollateralInfoPage(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Customer details")),
      );
    }
  }

  void _onSearchChanged(String? value) {
    if (_foundCustomer != null) {
      setState(() {
        _foundCustomer = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        child: AlertDialog(
          title: Row(
            children: [
              const Expanded(
                child: Text('Search Customer', textAlign: TextAlign.center),
              ),
              InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(
                    Icons.cancel_outlined,
                    color: Colors.black54,
                    size: 28,
                  ))
            ],
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * .8,
            child: FormBuilder(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Text(
                          "Search by ",
                          style:
                              TextStyle(color: Color.fromRGBO(20, 20, 43, 1)),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(bottom: 1),
                        child: Text("*", style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  CustomDropdown(
                    hintText: 'Select search by',
                    items: _searchOptions,
                    controller: _searchCtrl,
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
                        return "Please select search by type";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      setState(() {
                        _showCustomer = false;
                        _showEmptyCustomerList = false;
                        _selectedSearchType = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  FormBuilderTextField(
                    cursorColor: Colors.black,
                    name: 'number',
                    keyboardType: TextInputType.number,
                    decoration: buildInputDecoration(
                      context,
                      inputLabel: "",
                      inputHint: '',
                      backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
                      borderColor: const Color.fromRGBO(0, 0, 235, 0.11),
                    ),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                          errorText: "Please provide a value"),
                    ]),
                    onChanged: _onSearchChanged ,
                  ),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: CustomFlatButton(
                      icon: _isLoading
                          ? const SizedBox(
                              width: 15,
                              height: 15,
                              child: CircularProgressIndicator(
                                  color: Colors.white),
                            )
                          : Container(),
                      onPressed: _onSearchPressed,
                      color: AppTheme.primaryColor,
                      text: "Search customer",
                    ),
                  ),
                ),
              ],
            ),
            if (_showCustomer && _foundCustomer != null)
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: InkWell(
                  onTap: _onFoundCustomerTapped,
                  child: ListTile(
                    leading:
                        const Icon(Icons.account_circle_outlined, size: 45),
                    title: Text(_foundCustomer!.customerName),
                    isThreeLine: true,
                    subtitle: Text(
                      "Id: ${_foundCustomer!.idNumber} : ${_foundCustomer!.customerNo} \nPhone number: ${_foundCustomer!.mobileNumber}",
                    ),
                    visualDensity:
                        const VisualDensity(horizontal: -4, vertical: -4),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(
                          color: Color.fromRGBO(0, 0, 235, 0.11)),
                    ),
                  ),
                ),
              ),
            if (_showEmptyCustomerList)
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: ListTile(
                  title: const Text(
                      "No customer found using the above search criteria"),
                  visualDensity:
                      const VisualDensity(horizontal: -4, vertical: -4),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(
                        color: Color.fromRGBO(0, 0, 235, 0.11)),
                  ),
                ),
              ),
          ],
        ));
  }
}
