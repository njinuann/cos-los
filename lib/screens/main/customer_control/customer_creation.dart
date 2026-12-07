import 'dart:async';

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
import 'package:nawiriapp/screens/main/customer_control/customer_creation_ai.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/addon_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/address_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/aml_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/banking_relationship_information.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/collateralinfo_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/contact_info_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/customer_image_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/data.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/identification_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/nextofkin_screen.dart';
import 'package:nawiriapp/screens/main/customer_control/onboarding/personal_details.dart';
import 'package:provider/provider.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/utils/utils.dart';

import 'onboarding/misc_views.dart';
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
  }

  @override
  void initState() {
    super.initState();
    fetchUser();
    initiateApp();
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
          //expandedHeight: isSmallScreen ? 96 : 110,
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
        body:  CustomerForm()
      ),
    );
  }
}

/// Small circular avatar with initials, used in the app bar.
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
  final _formKey = GlobalKey<FormState>();

  int currentForm = 0;
  int totalForms = 9;

  @override
  Widget build(BuildContext context) {
    return  
            SingleChildScrollView(
              padding: const EdgeInsets.all(10),
              child: 
            Column( 
            children: 
            [
              _buildStepHeader(currentForm,totalForms),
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
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                      child: Form(key: _formKey, child: getScreen(currentForm)),
                    ),
                    
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Visibility(
                          visible: currentForm==0?false:true,
                          child:

                        OutlinedButton(
                          onPressed: ()=>{
                                setState(() {
                                  currentForm = currentForm==0?currentForm:currentForm-1;
                                print("Current Form: ${currentForm}");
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
                        Visibility(
                          visible: currentForm==totalForms?false:true,
                          child:
                        FilledButton(
                          onPressed: ()=>{
                            setState(() {
                              currentForm = currentForm>=totalForms?currentForm:currentForm+1;
                              print("Current Form: ${currentForm}");
                            })
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.navy,
                            padding:
                            const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Continue →',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        )
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              ),
            
            ],
            )
            );
  }

  Widget getScreen(int screenIndex){
    print("[MAGIK]Getting screen ${screenIndex}");
    switch (screenIndex){
      case 0:
        return PersonalDetailsUI();
      

      case 1:
        return AddressScreenUI();
     

      case 2:
        return ContactInfoUI();

      case 3:
        return IdentificationScreenUI();
      
      case 4:
        return BankingRelationshipInformationUI();
      
      case 5:
        return UserImagesUI();
      
      case 6:
        return NextOfKinUI();
      
      case 7:
        return CollateralInfoUI();
      
      case 8:
        return AMLInfoUI();
      
      case 9:
        return CustomInfoUI();
      default:
        return PersonalDetailsUI();
   
    }

    //return PersonalDetailsUI();
  }
  Widget _buildStepHeader(int currentForm, totalForms) {

    print("Customer Form At: ${currentForm}");
    return Container(
      //padding: const EdgeInsets.only(0.0),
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
          StepDots(current: currentForm, total: totalForms),
          Text('STEP ${currentForm+1} OF ${totalForms+1} — ${customerScreens[currentForm]}',
              style: TextStyle(
                  color: Colors.white.withOpacity(.8),
                  fontSize: 11,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w700)),
          //const SizedBox(height: 6),
          /*Text(customerScreens[currentForm],
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800)),*/
          //const SizedBox(height: 14),


        ],
      ),
    );
  }


}


class AddressScreenx extends StatefulWidget {
  const AddressScreenx({super.key});

  @override
  State<AddressScreenx> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreenx> {
  final _formKey = GlobalKey<FormState>();

  String? _country, _county, _town, _ward, _branch;
  final _postalCode = TextEditingController();
  final _postalAddress = TextEditingController();
  final _physicalAddress = TextEditingController();

  bool _saved = true;

  List<String> get _counties =>
      _country == null ? [] : kLocations[_country]!.keys.toList();
  List<String> get _towns => _county == null
      ? []
      : kLocations[_country]![_county]!.keys.toList();
  List<String> get _wards => _town == null
      ? []
      : kLocations[_country]![_county]![_town]!;

  String get _selectedLocation {
    final parts = [_ward, _town, _county, _country].whereType<String>();
    return parts.isEmpty ? 'Select your location above' : parts.join(', ');
  }

  @override
  void dispose() {
    _postalCode.dispose();
    _postalAddress.dispose();
    _physicalAddress.dispose();
    super.dispose();
  }

  void _markDirty() {
    if (_saved) setState(() => _saved = false);
  }

  void _saveDraft() {
    setState(() => _saved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Draft saved')),
    );
  }

  void _continue() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Address saved. Continuing to step 5…')),
      );
    }
  }

  // ───────────── build ─────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildStepHeader(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                      child: Form(key: _formKey, child: _buildFields()),
                    ),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.navy,
      foregroundColor: Colors.white,
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.savings_outlined,
                color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          const Text('fortune',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20)),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 14),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white38),
          ),
          child: const Text('Ref: FNS-813872',
              style: TextStyle(fontSize: 11, fontFamily: 'monospace')),
        ),
        const SizedBox(width: 8),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white38),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Home / Start over',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  Widget _buildStepHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.blue, Color(0xFF2E8BFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('STEP 4 OF 11 — WHERE YOU LIVE',
              style: TextStyle(
                  color: Colors.white.withOpacity(.8),
                  fontSize: 11,
                  letterSpacing: .8,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text('Address',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          //const _StepDots(current: 4, total: 11),
        ],
      ),
    );
  }

  Widget _buildFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.location_on_outlined, size: 18, color: AppColors.navy),
            SizedBox(width: 6),
            Text('RESIDENTIAL LOCATION',
                style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .6)),
          ],
        ),
        const Divider(height: 24, color: AppColors.blueLight, thickness: 1.5),

        _twoCol(
          _dropdown(
            label: 'Country of residence',
            required: true,
            value: _country,
            items: kLocations.keys.toList(),
            hint: 'Select country',
            onChanged: (v) => setState(() {
              _country = v;
              _county = _town = _ward = null;
              _saved = false;
            }),
          ),
          _dropdown(
            label: 'County / Region',
            required: true,
            helper: 'County is filtered by the selected country',
            value: _county,
            items: _counties,
            hint: 'Select county',
            onChanged: (v) => setState(() {
              _county = v;
              _town = _ward = null;
              _saved = false;
            }),
          ),
        ),
        _twoCol(
          _dropdown(
            label: 'Town / City',
            required: true,
            helper: 'Town / city is filtered by the selected county',
            value: _town,
            items: _towns,
            hint: 'Select town / city',
            onChanged: (v) => setState(() {
              _town = v;
              _ward = null;
              _saved = false;
            }),
          ),
          _dropdown(
            label: 'District / Ward',
            optional: true,
            helper: 'Optional; filtered by the selected town / city',
            value: _ward,
            items: _wards,
            hint: 'Select district / ward',
            validate: false,
            onChanged: (v) => setState(() {
              _ward = v;
              _saved = false;
            }),
          ),
        ),

        _label('Postal code', optional: true),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: TextFormField(
            controller: _postalCode,
            keyboardType: TextInputType.number,
            onChanged: (_) => _markDirty(),
            decoration: const InputDecoration(hintText: 'e.g. 00100'),
          ),
        ),
        const SizedBox(height: 10),
        Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
            children: [
              const TextSpan(text: 'Selected location: '),
              TextSpan(
                text: _selectedLocation,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: AppColors.navy),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        _label('Postal address', required: true),
        _helper('As used in official correspondence'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _postalAddress,
          onChanged: (_) => _markDirty(),
          decoration:
              const InputDecoration(hintText: 'e.g. P.O. Box 12345-00100 Nairobi'),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Postal address is required' : null,
        ),
        const SizedBox(height: 18),

        _label('Physical / residential address', required: true),
        const SizedBox(height: 8),
        TextFormField(
          controller: _physicalAddress,
          onChanged: (_) => _markDirty(),
          maxLines: 3,
          decoration:
              const InputDecoration(hintText: 'Building, road, estate'),
          validator: (v) => (v == null || v.trim().isEmpty)
              ? 'Physical address is required'
              : null,
        ),
        const SizedBox(height: 18),

        _label('Nearest Fortune SACCO branch', required: true),
        _helper('Select the branch most convenient to you'),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _branch,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textMuted),
          decoration: const InputDecoration(hintText: 'Select...'),
          items: kBranches
              .map((b) => DropdownMenuItem(value: b, child: Text(b)))
              .toList(),
          onChanged: (v) => setState(() {
            _branch = v;
            _saved = false;
          }),
          validator: (v) => v == null ? 'Please select a branch' : null,
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      decoration: const BoxDecoration(
        color: Color(0xFFF4F7FC),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 12,
        spacing: 12,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: _saveDraft,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textMuted,
                  side: const BorderSide(color: AppColors.border),
                  backgroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Save draft',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 12),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _saved ? 1 : 0.4,
                child: Text(
                  _saved ? 'Saved ✓' : 'Unsaved',
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blue),
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton(
                onPressed: () => Navigator.maybePop(context),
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
              ),
              const SizedBox(width: 12),
              FilledButton(
                onPressed: _continue,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Continue →',
                    style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────── helpers ─────────────
  Widget _twoCol(Widget a, Widget b) {
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth > 560;
      final children = wide
          ? [
              Expanded(child: a),
              const SizedBox(width: 16),
              Expanded(child: b),
            ]
          : [a, const SizedBox(height: 16), b];
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: wide
            ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: children)
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      );
    });
  }

  Widget _label(String text, {bool required = false, bool optional = false}) {
    return Text.rich(
      TextSpan(
        text: text,
        style: const TextStyle(
            fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.navy),
        children: [
          if (required)
            const TextSpan(
                text: ' *', style: TextStyle(color: AppColors.required)),
          if (optional)
            const TextSpan(
                text: '  (optional)',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textMuted)),
        ],
      ),
    );
  }

  Widget _helper(String text) => Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(text,
            style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
      );

  Widget _dropdown({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? helper,
    bool required = false,
    bool optional = false,
    bool validate = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label, required: required, optional: optional),
        if (helper != null) _helper(helper),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          key: ValueKey('$label-${items.length}-$value'),
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down, color: AppColors.textMuted),
          decoration: InputDecoration(hintText: hint),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: items.isEmpty ? null : onChanged,
          validator: (v) =>
              (validate && required && v == null) ? 'Required' : null,
        ),
      ],
    );
  }
}