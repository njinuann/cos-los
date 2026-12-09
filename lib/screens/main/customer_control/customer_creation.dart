import 'dart:async';

import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/core/encryption/encryption.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/core/local_storage/secure_storage.dart';
import 'package:nawiriapp/core/themes/responsive_config.dart';
import 'package:nawiriapp/features/auth/providers/idle_provider.dart';
import 'package:nawiriapp/features/customer/presentation/search_customer.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/reports/models/report_type.dart';
import 'package:nawiriapp/features/reports/presentation/loan_report_screen.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';
import 'package:nawiriapp/features/workflow/process/presentation/applications_list_screen.dart';
import 'package:nawiriapp/features/workflow/process/provider/wf_provider.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/addon_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/address_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/aml_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/banking_relationship_information.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/collateralinfo_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/contact_info_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/customer_image_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/data.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/helpers/network_helper.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/identification_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/nextofkin_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/personal_details.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/summary_screen.dart';
import 'package:provider/provider.dart';
import '../../../core/themes/app_theme.dart';
//import '../../../core/utils/utils.dart';
import 'onboarding/misc_views.dart';

/*
*MAGIX CODEBOX
*06/12/2026
*/
final personalKey = GlobalKey<PersonalDetailsState>();
final addressKey = GlobalKey<AddressScreenState>();
final contactKey = GlobalKey<ContactInfoState>();
final identificationKey = GlobalKey<IdentificationScreenState>();
final bankingKey = GlobalKey<BankingRelationshipInformationState>();
final imagesKey = GlobalKey<UserImagesState>();
final nextOfKinKey = GlobalKey<NextOfKinState>();
final collateralKey = GlobalKey<CollateralInfoState>();
final amlKey = GlobalKey<AMLInfoState>();
final customKey = GlobalKey<CustomInfoState>();

late final List<GlobalKey<State>> _stepKeys = [
  personalKey, addressKey, contactKey, identificationKey, bankingKey,
  imagesKey, nextOfKinKey, collateralKey, amlKey, customKey,
];
abstract class StepFormState {
  GlobalKey<FormBuilderState> get globalFormKey;
}
const int totalForms = 10;
final ValueNotifier<int> currentForm = ValueNotifier<int>(0);

final _formKey = GlobalKey<FormState>();
late PersonalDetailsUI personalDetailsUI;
late AddressScreenUI addressScreenUI;
late ContactInfoUI contactInfoUI;
late IdentificationScreenUI identificationScreenUI;
late BankingRelationshipInformationUI bankingRelationshipInformationUI;
late UserImagesUI userImagesUI;
late NextOfKinUI nextOfKinUI;
late CollateralInfoUI collateralInfoUI;
late AMLInfoUI amlInfoUI;
late CustomInfoUI customInfoUI;
late StepSummaryScreen summaryScreen;
const _stepNames = [
  'personalDetails', 'address', 'contactInfo', 'identification',
  'bankingRelationship', 'userImages', 'nextOfKin', 'collateral',
  'amlInfo', 'customInfo',
];

class _ServiceItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ServiceItem(
      {required this.icon, required this.title, required this.onTap});
}

class CustomerScreen extends StatefulWidget {
  const CustomerScreen({super.key});

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

abstract interface class MultiEntryStep {
  /// Current values of every entry, no validation.
  List<Map<String, dynamic>> getValues();
}

class _CustomerScreenState extends State<CustomerScreen> {
  String userRole = "";
  String userName = "";
  bool _loadingUser = true;
  bool _initializing = true;


  final IdleService idleService = IdleService();
  final SecureStorage secureStorage = SecureStorage();

  List<ApplicationsSummary>? pendingApprovals;
  List<String> _permissions = [];

  DateTime? _lastBackPress;
  static const _doubleBackWindow = Duration(seconds: 2);

  Future<void> fetchUser() async {
    final userName = await secureStorage.getUserProfile();
    final roles = await secureStorage.getRoles();
    final permissions = await secureStorage.getPermissions();

    if (!mounted) return;

    setState(() {
      this.userName = userName ?? '';
      if (roles.isNotEmpty) {
        this.userRole = roles.first ?? '';
      }
      _loadingUser = false;
      _permissions = permissions;
    });
  }
  /*
  Future<void> initiateApp() async {
    try {
      await Future.wait([
        context.read<ProductProvider>().loadLoanProducts(),
        context.read<ApplicationProvider>().queryInitialData(),
        context.read<ApplicationProvider>().queryInitialData(),
      ]);
    }finally{
      if (mounted) {
        setState(() {
          _initializing = false;
        });
      }
    }
  }*/

  @override
  void initState() {
    super.initState();
    fetchUser();
    //initiateApp();
    CustomDropdownService.baseUrl = 'http://10.0.2.2:8080/los/api/v1/dropdowns';
    print("Using Custom Dropdown Service At: ${CustomDropdownService.baseUrl}");
  }

  String get _initials {
    if (userName.isEmpty) return "?";
    final parts = userName.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  bool hasPermission(String permission) {
    return _permissions.contains(permission);
  }

 

  Map<String, dynamic> getALLValues() {
  debugPrint('[MAGIK_LOG] GETTING ALL VALUES');
  final result = <String, dynamic>{};

  for (var i = 0; i < _stepKeys.length; i++) {
    final Object? state = _stepKeys[i].currentState; // Object?, not State

    final Object values;
    if (state is MultiEntryStep) {
      values = state.getValues();                                    // List<Map>
    } else if (state is StepFormState) {
      values = state.globalFormKey.currentState?.instantValue ?? {}; // Map
    } else {
      values = {};
    }

    debugPrint('[MAGIK_LOG] Values AT ${_stepNames[i]}: $values');
    result[_stepNames[i]] = values;
  }
  return result;
}

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isMediumScreen = screenWidth >= 600 && screenWidth < 1200;

    final horizontalPadding = isSmallScreen
        ? 20.0
        : isMediumScreen
            ? screenWidth * 0.1
            : screenWidth * 0.13;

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
        appBar: AppBar(
          backgroundColor: AppTheme.primaryColor,
          
              automaticallyImplyLeading: false,
              systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.light,
              ),
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: EdgeInsets.only(
                    left: horizontalPadding,
                    bottom: 16,
                    right: horizontalPadding),
                title: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Avatar(initials: _initials),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _loadingUser
                                ? "Welcome"
                                : (userName.isEmpty ? "Welcome" : userName),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          if (!_loadingUser && userRole.isNotEmpty)
                            Text(
                              userRole,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                background: Container(color: AppTheme.primaryColor),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: IconButton(
                    icon: const Icon(Icons.exit_to_app_outlined,
                        color: Colors.white),
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamedAndRemoveUntil("/login", (route) => false);
                    },
                  ),
                ),
              ],
        ),
        backgroundColor: const Color(0xFFF6F7FB),
        body:  CustomerForm(),
        bottomNavigationBar: Padding(
            padding: EdgeInsetsGeometry.fromLTRB(0, 0, 0, 50),
            child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Visibility(
                              visible: currentForm.value==0?false:true,
                              child: OutlinedButton(
                                onPressed: ()=>{
                                      setState(() {
                                        currentForm.value = currentForm.value==0?currentForm.value:currentForm.value-1;
                                      print("Current Form: ${currentForm.value}");
                                  })
                                },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.navy,
                                side: const BorderSide(color: AppColors.border),
                                backgroundColor: Colors.white,
                                padding:
                                const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('← Back',
                                  style: TextStyle(fontWeight: FontWeight.w700)),
                            )
                        ),

                        const SizedBox(width: 12),
                        currentForm.value < (totalForms-1)?
                        Visibility(
                          visible: currentForm.value==totalForms?false:true,
                          child:
                        FilledButton(
                          onPressed: ()=>{
                            getALLValues(),
                            setState(() {

                              currentForm.value = currentForm.value>totalForms?currentForm.value:currentForm.value+1;
                              print("Current Form: ${currentForm.value}");
                            })
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.navy,
                            padding:
                            const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child:  Text('Continue →',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        )
                        ):FilledButton(
                          onPressed: ()=>{
                            Navigator.of(context).push(MaterialPageRoute(
  builder: (_) => StepSummaryScreen(
    stepKeys: _stepKeys,
    stepNames: _stepNames,
    //onEdit: (i) => _goToStep(i),              // your own jump-to-step method
    //onSubmit: (values) => _submit(values),    // optional; omit for a read-only view
    hiddenKeys: {'id'},                       // optional
    fieldLabels: {'phoneNo': 'Phone Number'}, // optional
  ),
)),
                            /*setState(() {

                              currentForm.value = currentForm.value>totalForms?currentForm.value:currentForm.value+1;
                              print("Current Form: ${currentForm.value}");
                            })*/
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.navy,
                            padding:
                            const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child:  Text('Summarize →',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ],
                    )),
      ),
    );
  }
}


class _Avatar extends StatelessWidget {
  final String initials;

  const _Avatar({required this.initials});

  @override
  Widget build(BuildContext context) {
    return 
    InkWell(
      onTap: () => {
        Navigator.of(context).pushNamedAndRemoveUntil("/home", (route) => false)
      },

      child: Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.4), width: 1),
      ),
      child: Text(
        initials,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
      ),
    ),
    );
    
  }
}

class CustomerForm extends StatefulWidget{
  

  @override
  State<StatefulWidget> createState() {
    return _CustomerForm();
  }
  
}


class _CustomerForm extends State<CustomerForm>{
  

  @override
  void initState() {
    super.initState();
    /*
    personalDetailsUI = PersonalDetailsUI();

    addressScreenUI = AddressScreenUI();
    contactInfoUI = ContactInfoUI();
    identificationScreenUI = IdentificationScreenUI();
    bankingRelationshipInformationUI = BankingRelationshipInformationUI();
    userImagesUI = UserImagesUI();
    nextOfKinUI = NextOfKinUI();
    collateralInfoUI = CollateralInfoUI();
    amlInfoUI = AMLInfoUI();
    customInfoUI = CustomInfoUI();*/

    personalDetailsUI = PersonalDetailsUI(key: personalKey);
    addressScreenUI = AddressScreenUI(key: addressKey);
    contactInfoUI = ContactInfoUI(key: contactKey);
    identificationScreenUI = IdentificationScreenUI(key: identificationKey);
    bankingRelationshipInformationUI = BankingRelationshipInformationUI(key: bankingKey);
    userImagesUI = UserImagesUI(key: imagesKey);
    nextOfKinUI = NextOfKinUI(key: nextOfKinKey);
    collateralInfoUI = CollateralInfoUI(key: collateralKey);
    amlInfoUI = AMLInfoUI(key: amlKey);
    customInfoUI = CustomInfoUI(key: customKey);

    summaryScreen = StepSummaryScreen(stepKeys: _stepKeys, stepNames: _stepNames);
  }

  
  @override
  Widget build(BuildContext context) {
    return  
            SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: 
            Column( 
            children: 
            [
              _buildStepHeader(),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navy.withOpacity(.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: 
                Center( child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                      child: Form(key: _formKey, child: getScreen()),
                    ),
                    
                  ],
                ),
              ),
              
              ),
            
            ],
            )
            );
  }

  Widget getScreen(){
    print("[MAGIK]Getting screen at: ${currentForm.value}");
    
    return IndexedStack(
        index: currentForm.value,
        children: [
          personalDetailsUI,
          addressScreenUI,
          contactInfoUI,
          identificationScreenUI,
          bankingRelationshipInformationUI,
          userImagesUI,
          nextOfKinUI,
          collateralInfoUI,
          amlInfoUI,
          customInfoUI,
          
          //currentForm==(totalForms-1)?summaryScreen:personalDetailsUI
        ],
      );
      /*
    switch (screenIndex) {
        case 0:
          return personalDetailsUI;
        case 1:
          return addressScreenUI;
        case 2:
          return contactInfoUI;
        case 3:
          return identificationScreenUI;
        case 4:
          return bankingRelationshipInformationUI;
        case 5:
          return userImagesUI;
        case 6:
          return nextOfKinUI;
        case 7:
          return collateralInfoUI;
        case 8:
          return amlInfoUI;
        case 9:
          return customInfoUI;
        default:
          return const SizedBox.shrink();
    }*/
  }



  
  Widget _buildStepHeader() {

    print("Customer Form At: ${currentForm.value}");
    return Container(
      
      padding: const EdgeInsets.fromLTRB(24, 5, 24, 0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.navy, Color.fromARGB(255, 11, 64, 129)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StepDots(current: currentForm.value, total: totalForms),
          Text('STEP ${currentForm.value+1} OF ${totalForms+1} — ${customerScreens[currentForm.value]}',
              style: TextStyle(
                  color: Colors.white.withOpacity(.8),
                  fontSize: 11,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w700)),
  

        ],
      ),
    );
  }
}