import 'dart:async';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';
import 'package:nawiriapp/core/components/custom_input_field.dart';
import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/collateral/provider/collateral_provider.dart';
import 'package:nawiriapp/features/documents/presentation/document_upload.dart';
import 'package:nawiriapp/features/loans/collateral/models/collateral.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/stepper/loan_stepper.dart';
import 'package:nawiriapp/features/stepper/loan_steps.dart';
import 'package:nawiriapp/helpers/build_input_decoration.dart';
import 'package:provider/provider.dart';
import 'package:time_picker_spinner_pop_up/time_picker_spinner_pop_up.dart';

import '../../../../core/components/custom_button.dart';
import '../../../../core/components/custom_confirmation_dialog.dart';
import '../../../../core/themes/app_theme.dart';
import '../../../../core/utils/utils.dart';

class CollateralInfoPage extends StatefulWidget {
  final LoanJourney journey;

  CollateralInfoPage({required this.journey, super.key});

  @override
  _CollateralInfoPageState createState() => _CollateralInfoPageState();
}

class _CollateralInfoPageState extends State<CollateralInfoPage> {
  final _formKey = GlobalKey<FormBuilderState>();
  List<Map<String, dynamic>> _collateralAssets = [];
  List<Collateral> collaterals = [];

  List<DropdownOption> collateralType = [];
  List<DropdownOption> collateralCategories = [];
  List<DropdownOption> _allStates = [];
  List<DropdownOption> _allDistricts = [];
  List<DropdownOption> _allCities = [];

  // Controllers
  List<TextEditingController> _marketValueControllers = [];
  List<TextEditingController> _forcedSaleControllers = [];
  List<TextEditingController> _forcedSalePercentageControllers = [];
  List<TextEditingController> _coverageFactorControllers = [];
  List<TextEditingController> _refNumberControllers = [];
  List<TextEditingController> _descriptionControllers = [];
  List<TextEditingController> _streetNameControllers = [];
  List<TextEditingController> _regNumberControllers = [];
  List<SingleSelectController<String?>> _districtsControllers = [];
  List<SingleSelectController<String?>> _citiesControllers = [];
  List<SingleSelectController<String?>> _statesControllers = [];
  List<SingleSelectController<String?>> _collateralTypeControllers = [];
  List<SingleSelectController<String?>> _collateralCategoryControllers = [];

  // Selection values
  List<String?> _selectedCollateralTypes = [];
  List<String?> _selectedCollateralCategory = [];
  List<String?> _selectedStates = [];
  List<String?> _selectedCities = [];
  List<String?> _selectedDistricts = [];


  List<DateTime?> _maturityDates = [];
  late double appliedAmount;

  @override
  void initState() {
    super.initState();
    fetchCollateralData();
    _initializeCollateralAssets();


    print("_collateralAssets: ${_collateralAssets.length}");
    print("_selectedStates: ${_selectedStates.length}");
    print("_selectedCities: ${_selectedCities.length}");
    print("_statesControllers: ${_statesControllers.length}");
    print("_citiesControllers: ${_citiesControllers.length}");
    print("_districtsControllers: ${_districtsControllers.length}");
  }

  bool _shouldShowButton() {
    return true;
  }

  Future<void> fetchCollateralData() async {
    final provider = context.read<ApplicationProvider>();

    if (provider.dropdowns == null) {
      await context.read<ApplicationProvider>().queryInitialData();
      if (!mounted) return;
    }

    final dropdowns = provider.dropdowns;

    if (dropdowns == null) return;

    setState(() {
      collateralType = dropdowns!.collateralTypes;
      collateralCategories = dropdowns!.collateralCategories;
      _allStates = dropdowns!.counties;
      _allDistricts = dropdowns!.districts;
      _allCities = dropdowns!.cities;
    });
  }

  void _initializeCollateralAssets() {
    final provider = context.read<ApplicationProvider>();
    final existing = provider.application.collateral;

    if (existing != null && existing.isNotEmpty) {
      collaterals = existing;
      _collateralAssets = existing.map((c) => _collateralToMap(c)).toList();
    } else {
      _collateralAssets.add(_createEmptyCollateral());
      collaterals.add(Collateral());
    }

    _initializeControllers();
    _initializeSelectionValues();
  }

  Map<String, dynamic> _collateralToMap(Collateral c) {
    return {
      'isCollateral': true,
      'assetType': c.collateralTypeOption?.id,
      'collateralCategory': c.collateralCategoryOption?.id,
      'collateralReferenceNumber': c.collateralRef,
      'description': c.collateralDesc,
      'openMarketValue': c.marketValue,
      'forcedSaleValue': c.forcedValue,
      'forceSalePercentage': '',
      'averageCoverageFactor': c.lendingPercentage.isNotEmpty ? c
          .lendingPercentage : 100,
      'streetName': c.addrLine1,
      'state': c.stateOption?.id,
      'city': c.cityOption?.id,
      'district': c.districtOption?.id,
      'maturityDate': c.collateralVerifiedDate.isNotEmpty ? c
          .collateralVerifiedDate : null,
    };
  }

  Map<String, dynamic> _createEmptyCollateral() {
    return {
      'isCollateral': true,
      'assetType': null,
      'collateralCategory': '',
      'collateralReferenceNumber': '',
      'description': '',
      'registrationNumber': '',
      'collateralValue': '',
      'forcedSaleValue': '',
      'forceSalePercentage': '',
      'averageCoverageFactor': 100,
      'openMarketValue': '',
      'maturityDate': null,
    };
  }

  void _initializeControllers() {
    _collateralCategoryControllers = _initSelectDropdownControllers(
        'collateralCategory', collateralCategories);
    _collateralTypeControllers =
        _initSelectDropdownControllers('assetType', collateralType);
    _marketValueControllers = _initControllers('openMarketValue');
    _forcedSaleControllers = _initControllers('forcedSaleValue');
    _forcedSalePercentageControllers = _initControllers('forcedSalePercentage');
    _coverageFactorControllers = _initControllers('averageCoverageFactor');
    _refNumberControllers = _initControllers('collateralReferenceNumber');
    _descriptionControllers = _initControllers('description');
    _streetNameControllers = _initControllers('streetName');
    _regNumberControllers = _initControllers('registrationNumber');
    _statesControllers = _initSelectDropdownControllers('state', _allStates);
    _citiesControllers = _initSelectDropdownControllers('city', _allCities);
    _districtsControllers =
        _initSelectDropdownControllers('district', _allDistricts);
  }

  String _getButtonLabel() {
    return "Proceed";
  }

  Future<void> createCollateral() async {
    for (final collateral in collaterals) {
      await context.read<CollateralProvider>().createCollateral(collateral);
    }
  }

  Future<void> _handleContinue() async {
    try {
      print("collateral data : " + collaterals.toString());
      // await createCollateral();
      final provider = context.read<ApplicationProvider>();
      provider.application.collateral = collaterals;

      if (!mounted) return;

      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, animation, __) =>
              DocumentUpload(journey: widget.journey),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  void _initializeSelectionValues() {
    _selectedCollateralCategory = List.generate(
      _collateralAssets.length,
          (i) => _collateralAssets[i]['collateralCategory']?.toString(),
    );
    _selectedCollateralTypes = List.generate(
      _collateralAssets.length,
          (i) => _collateralAssets[i]['assetType']?.toString(),
    );
    _maturityDates = List.generate(
      _collateralAssets.length,
          (i) =>
      _collateralAssets[i]['maturityDate'] != null
          ? DateTime.parse(_collateralAssets[i]['maturityDate'])
          : null,
    );

    // Initialize district and sector selections
    _selectedDistricts = List.generate(
      _collateralAssets.length,
          (i) => _collateralAssets[i]['district']?.toString(),
    );

    _selectedCities = List.generate(
      _collateralAssets.length,
          (i) => _collateralAssets[i]['city']?.toString(),
    );

    _selectedStates = List.generate(_collateralAssets.length, (i) =>
        _collateralAssets[i]['state']?.toString(),);
  }

  List<TextEditingController> _initControllers(String field) {
    return List.generate(
      _collateralAssets.length,
          (index) =>
          TextEditingController(
            text: _collateralAssets[index][field]?.toString() ?? '',
          ),
    );
  }

  List<TextEditingController> _initDropdownControllers(String field,
      List<DropdownOption> options) {
    return List.generate(_collateralAssets.length, (index) {
      final id = _collateralAssets[index][field]?.toString();
      final match = options.where((o) => o.id == id);
      final label = match.isNotEmpty ? match.first.description : '';
      return TextEditingController(text: label);
    });
  }

  List<SingleSelectController<String?>> _initSelectDropdownControllers(
      String field, List<DropdownOption> options,) {
    return List.generate(_collateralAssets.length, (index) {
      final id = _collateralAssets[index][field]?.toString();

      final match = options.where((o) => o.id == id);

      final label = match.isNotEmpty
          ? match.first.description
          : null;

      return SingleSelectController<String?>(label);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  void _addCollateralAsset() {
    int limit = 5;
    if (_collateralAssets.length >= limit) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Maximum of $limit collateral assets allowed')),
      );
      return;
    }

    setState(() {
      _collateralAssets.add(_createEmptyCollateral());
      _addControllers();
      collaterals.add(Collateral());
      _addSelectionValues();
    });
    // _updateProvider();
  }

  void _addControllers() {
    _marketValueControllers.add(TextEditingController());
    _forcedSaleControllers.add(TextEditingController());
    _forcedSalePercentageControllers.add(TextEditingController());
    _coverageFactorControllers.add(TextEditingController());
    _refNumberControllers.add(TextEditingController());
    _descriptionControllers.add(TextEditingController());
    _streetNameControllers.add(TextEditingController());
    _regNumberControllers.add(TextEditingController());
    _collateralTypeControllers.add(SingleSelectController<String?>(null));
    _collateralCategoryControllers.add(SingleSelectController<String?>(null));
    _statesControllers.add(SingleSelectController<String?>(null));
    _citiesControllers.add(SingleSelectController<String?>(null));
    _districtsControllers.add(SingleSelectController<String?>(null));
  }

  void _addSelectionValues() {
    _selectedCollateralTypes.add(null);
    _maturityDates.add(null);
    _selectedCollateralCategory.add(null);
    _selectedDistricts.add(null);
    _selectedCities.add(null);
    _selectedStates.add(null);
  }

  Future<void> _confirmAndRemoveAsset(int index) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        final description = _collateralAssets[index]['description'];
        final message = description != null
            ? "Are you sure you want to remove $description?"
            : "Are you sure you want to remove this collateral asset?";
        return CustomConfirmationDialog(
          message: message,
          title: 'Confirm Removal',
        );
      },
    );
    if (confirm == true) {
      _removeAsset(index);
    }
  }

  void _removeAsset(int index) {
    setState(() {
      _collateralAssets.removeAt(index);
      _removeControllers(index);
      collaterals.removeAt(index);
      _removeSelectionValues(index);
    });
    // _updateProvider();
  }

  void _removeControllers(int index) {
    _marketValueControllers[index].dispose();
    _marketValueControllers.removeAt(index);
    _forcedSaleControllers[index].dispose();
    _forcedSaleControllers.removeAt(index);
    _forcedSalePercentageControllers[index].dispose();
    _forcedSalePercentageControllers.removeAt(index);
    _coverageFactorControllers[index].dispose();
    _coverageFactorControllers.removeAt(index);
    _refNumberControllers[index].dispose();
    _refNumberControllers.removeAt(index);
    _descriptionControllers[index].dispose();
    _descriptionControllers.removeAt(index);
    _streetNameControllers[index].dispose();
    _streetNameControllers.removeAt(index);
    _regNumberControllers[index].dispose();
    _regNumberControllers.removeAt(index);
    _collateralCategoryControllers[index].dispose();
    _collateralCategoryControllers.removeAt(index);
    _collateralTypeControllers[index].dispose();
    _collateralTypeControllers.removeAt(index);
    _statesControllers[index].dispose();
    _citiesControllers[index].dispose();
    _districtsControllers[index].dispose();
    _statesControllers.removeAt(index);
    _citiesControllers.removeAt(index);
    _districtsControllers.removeAt(index);
  }

  void _removeSelectionValues(int index) {
    _selectedCollateralTypes.removeAt(index);
    _selectedCollateralCategory.removeAt(index);
    _maturityDates.removeAt(index);
    _selectedDistricts.removeAt(index);
    _selectedStates.removeAt(index);
    _selectedCities.removeAt(index);
  }

  void _handleFieldChange(int index, String field, dynamic value) {
    if (!mounted) return;

    setState(() {
      _collateralAssets[index][field] = value;

      if (field == 'forcedSaleValue' || field == 'averageCoverageFactor') {
        _calculateDerivedValues(index);
      }
    });

    final collateral = collaterals[index];
    switch (field) {
      case 'type':
        collateral.collateralTypeOption = value as DropdownOption;
        break;

      case 'category':
        collateral.collateralCategoryOption = value as DropdownOption;
        break;

      case 'collateralReferenceNumber':
        collateral.collateralRef = value?.toString() ?? '';
        break;

      case 'openMarketValue':
        collateral.marketValue = value?.toString() ?? '';
        break;

      case 'forcedSaleValue':
        collateral.forcedValue = value?.toString() ?? '';
        break;

      case 'averageCoverageFactor':
        collateral.lendingPercentage = value?.toString() ?? '';
        break;

      case 'streetName':
        collateral.addrLine1 = value?.toString() ?? '';
        break;

      case 'city':
        collateral.cityOption = value as DropdownOption;
        break;

      case 'state':
        collateral.stateOption = value as DropdownOption;
        break;

      case 'country':
        collateral.countryCode = value?.toString() ?? '';
        break;

      case 'district':
        collateral.districtOption = value as DropdownOption;
        break;

      case 'issueDate':
        collateral.collateralIssueDate = value?.toString() ?? '';
        break;

      case 'verifiedDate':
        collateral.collateralVerifiedDate = value?.toString() ?? '';
        break;
    }
  }

  void _handleDateFieldChange(int index, DateTime? value) {
    if (!mounted) return;
    setState(() {
      _maturityDates[index] = value;
      _collateralAssets[index]['maturityDate'] = formatDate(value);
    });
    // _updateProvider();
  }

  void _calculateDerivedValues(int index) {
    // Only calculate if this is a collateral asset
    if (_collateralAssets[index]['isCollateral'] != true) {
      _collateralAssets[index]['forceSalePercentage'] = '';
      _forcedSalePercentageControllers[index].text = '';
      return;
    }

    final forcedSaleValue = _tryParse(_forcedSaleControllers[index].text) ?? 0;
    final coverageFactor = double.tryParse(
        _coverageFactorControllers[index].text) ?? 0;

    // Calculate forced sale value (market value * coverage factor percentage)
    final forceSalePercentage = (appliedAmount * (coverageFactor / 100))
        .toStringAsFixed(0);

    _collateralAssets[index]['forceSalePercentage'] = forceSalePercentage;
    _forcedSalePercentageControllers[index].text =
        formatNumber(forceSalePercentage);
  }

  double _tryParse(String value) {
    if (value
        .trim()
        .isEmpty) return 0;

    final numericString = value.replaceAll(',', '');
    return double.tryParse(numericString) ?? 0;
  }

  void _handleBack(BuildContext context) async {
    FocusScope.of(context).unfocus();
    await Future.delayed(const Duration(milliseconds: 100));
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  void dispose() {
    for (var controller in _marketValueControllers) {
      controller.dispose();
    }
    for (var controller in _forcedSaleControllers) {
      controller.dispose();
    }
    for (var controller in _forcedSalePercentageControllers) {
      controller.dispose();
    }
    for (var controller in _coverageFactorControllers) {
      controller.dispose();
    }
    for (var controller in _refNumberControllers) {
      controller.dispose();
    }
    for (var controller in _descriptionControllers) {
      controller.dispose();
    }
    for (var controller in _streetNameControllers) {
      controller.dispose();
    }
    for (var controller in _regNumberControllers) {
      controller.dispose();
    }
    for (var controller in _collateralTypeControllers) {
      controller.dispose();
    }
    for (var controller in _collateralCategoryControllers) {
      controller.dispose();
    }
    for (var controller in _statesControllers) {
      controller.dispose();
    }
    for (var controller in _citiesControllers) {
      controller.dispose();
    }
    for (var controller in _districtsControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // String get currencySymbol => Provider.of<ConfigProvider>(context, listen: false).currentCurrency["symbol"];
  String get currencySymbol => "KES ";

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _handleBack(context);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
            backgroundColor: AppTheme.primaryColor,
            elevation: 0,
            title: Text(
              "Collateral Assets",
              style: Theme
                  .of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppTheme.wvWhite,
                  fontSize: 18),
              textAlign: TextAlign.start,
            ),
            leading: IconButton(
                onPressed: () => _handleBack(context),
                icon: const Icon(Icons.arrow_back_sharp,
                    color: AppTheme.wvWhite)),
            systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarColor: AppTheme.primaryColor,
              statusBarIconBrightness: Brightness.dark,
            )),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _addCollateralAsset,
          icon: const Icon(Icons.add),
          label: const Text("Add Asset"),
          backgroundColor: AppTheme.black,
          foregroundColor: AppTheme.wvWhite,
        ),
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              LoanStepper(
                  journey: widget.journey, currentStep: LoanStep.collateral),
              const SizedBox(height: 10),
              Expanded(child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery
                        .of(context)
                        .viewInsets
                        .bottom,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20.0),
                    child: FormBuilder(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ..._collateralAssets
                              .asMap()
                              .entries
                              .map((entry) {
                            final index = entry.key;
                            final asset = entry.value;
                            return _buildCollateralCard(index, asset);
                          }).toList(),
                          SizedBox(height: 20),
                          _buildCollateralSummary(),
                          SizedBox(height: 80),
                          if (_shouldShowButton())
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.05,
                              ),
                              child: CustomButton(
                                label: _getButtonLabel(),
                                onPressed: _handleContinue,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollateralCard(int index, Map<String, dynamic> asset) {
    if (collateralCategories.isEmpty ||
        collateralType.isEmpty ||
        _allStates.isEmpty ||
        _allCities.isEmpty ||
        _allDistricts.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final allCollateralTypes = context
        .watch<ApplicationProvider>()
        .dropdowns!
        .collateralTypes;
    final filteredTypes = allCollateralTypes.where((type) =>
    type.parentId == _selectedCollateralCategory[index],).toList();

    final filteredCities = _allCities.where((c) =>
    c.parentId == _selectedStates[index],).toList();
    final filteredDistricts = _allDistricts.where((d) =>
    d.parentId == _selectedCities[index],).toList();

    return Container(
      margin: EdgeInsets.only(bottom: 50),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppTheme.wvWhite,
            width: 2,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Collateral Asset ${index + 1}".toUpperCase(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          if (_collateralAssets.length > 1)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _confirmAndRemoveAsset(index),
            ),
        ],
      ),
      SizedBox(height: 4),
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 8),
                child: Text(
                  "Collateral Category ",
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
          CustomDropdown.search(
              hintText: "Select Collateral Category",
              items: collateralCategories.map((e) => e.description).toList(),
              controller: _collateralCategoryControllers[index],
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
                  return "Please select collateral category";
                }
                return null;
              },

              onChanged: (value) {
                final category = collateralCategories.firstWhere(
                      (e) => e.description == value,
                );

                setState(() {
                  _selectedCollateralCategory[index] = category.id;
                  _selectedCollateralTypes[index] = null;

                  _collateralTypeControllers[index].clear();
                });

                _handleFieldChange(index, 'category', category);
              }
          ),
        ],
      ),

      const SizedBox(height: 4),
      Column(
          mainAxisSize: MainAxisSize.min,
          children: [
      const Row(
      children: [
      Padding(
      padding: EdgeInsets.only(left: 8),
      child: Text(
        "Collateral Type ",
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
    CustomDropdown.search(
    hintText: "Select Collateral Type",
    items: filteredTypes.isEmpty ? ["Select collateral category first"] : filteredTypes.map((e) => e.description).toList(),
    controller: _collateralTypeControllers[index],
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
    return "Please select collateral type";
    }
    return null;
    },
    onChanged: (value) {
    final type = filteredTypes.firstWhere(
    (e) => e.description == value,
    );

    setState(() {
    _selectedCollateralTypes[index] = type.id;
    });

    _handleFieldChange(index, 'type', type);
    }
    ),
    ],
    ),
    const SizedBox(height: 4),
    /* reference number */
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "Collateral Reference Number ",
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
    name: "refNumber_$index",
    controller: _refNumberControllers[index],
    onChanged: (value) => _handleFieldChange(index, 'collateralReferenceNumber', value),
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
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "Collateral Description ",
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
    name: "description_$index",
    controller: _descriptionControllers[index],
    onChanged: (value) => _handleFieldChange(index, 'description', value),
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
    SizedBox(height: 8),
    // Valuation Section
    Text(
    "VALUATION INFORMATION",
    style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryColor,
    ),
    ),
    SizedBox(height: 4),
    Row(
    children: [
    Expanded(
    child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "Open Market Value ",
    style: TextStyle(color: Colors.black),
    ),
    ),
    Padding(
    padding: EdgeInsets.only(bottom: 1),
    child: Text(
    "*",
    style: TextStyle(color: Colors.red),
    ),
    ),
    ],
    ),
    const SizedBox(height: 4),
    Container(
    decoration: BoxDecoration(
    border: Border.all(
    color: const Color.fromRGBO(0, 0, 235, 0.11),
    width: 1,
    ),
    borderRadius: BorderRadius.circular(8),
    ),
    child: FormBuilderTextField(
    name: "marketValue_$index",
    controller: _marketValueControllers[index],
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    cursorColor: Colors.black,
    inputFormatters: [
    CurrencyInputFormatter()
    ],
    onChanged: (value) =>
    _handleFieldChange(index, 'openMarketValue', value),
    decoration: buildInputDecoration(
    context,
    inputLabel: "",
    inputHint: "",
    prefixText: currencySymbol,
    backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
    ),
    ),
    ),
    ],
    ),
    ),
    const SizedBox(width: 16),
    Expanded(
    child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "Forced Sale Value ",
    style: TextStyle(color: Colors.black),
    ),
    ),
    Padding(
    padding: EdgeInsets.only(bottom: 1),
    child: Text(
    "*",
    style: TextStyle(color: Colors.red),
    ),
    ),
    ],
    ),
    const SizedBox(height: 4),
    Container(
    decoration: BoxDecoration(
    border: Border.all(
    color: const Color.fromRGBO(0, 0, 235, 0.11),
    width: 1,
    ),
    borderRadius: BorderRadius.circular(8),
    ),
    child: FormBuilderTextField(
    name: "forcedValue_$index",
    controller: _forcedSaleControllers[index],
    inputFormatters: [
    CurrencyInputFormatter()
    ],
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    cursorColor: Colors.black,
    onChanged: (value) =>
    _handleFieldChange(index, 'forcedSaleValue', value),
    decoration: buildInputDecoration(
    context,
    inputLabel: "",
    inputHint: "",
    prefixText: currencySymbol,
    backgroundColor: const Color.fromRGBO(253, 253, 255, 1),
    ),
    ),
    ),
    ],
    ),
    ),
    ],
    ),
    const SizedBox(height: 4),
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "Lendable Factor(%) ",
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
    name: "coverageFactor_$index",
    controller: _coverageFactorControllers[index],
    keyboardType: TextInputType.number,
    onChanged: (value) => _handleFieldChange(index, 'averageCoverageFactor', value),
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
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "Maturity date",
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
    _maturityDates[index] == null ? "Select Maturity Date" : DateFormat('dd/MM/yyyy').format(_maturityDates[index]!),
    style: const TextStyle(
    overflow: TextOverflow.ellipsis,
    color: Colors.black),
    ),
    ),
    ),
    ],
    );
    },
    onChange: (value) => _handleDateFieldChange(index, value),
    ),
    ],
    ),

    SizedBox(height: 8),
    Text(
    "ADDRESS INFORMATION",
    style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppTheme.primaryColor,
    ),
    ),
    SizedBox(height: 8),
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "County ",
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
    CustomDropdown.search(
    hintText: "Select County",
    items: _allStates.map((e) => e.description).toList(),
    controller: _statesControllers[index],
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
            return "Please select County";
          }
          return null;
        },
    onChanged: (value) {
    final category = _allStates.firstWhere(
    (e) => e.description == value,
    );

    setState(() {
    _selectedStates[index] = category.id;
    _selectedCities[index] = null;
    _citiesControllers[index].clear();
    });

    _handleFieldChange(index, 'state', category);
    }
    ),
    ],
    ),
    SizedBox(height: 4),
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "City ",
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
    CustomDropdown.search(
    hintText: "Select City",
    items: filteredCities.isEmpty ? ["Select county first"] : filteredCities.map((e) => e.description).toList(),
    controller: _citiesControllers[index],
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
    return "Please select city";
    }
    return null;
    },
    onChanged: (value) {
    final type = filteredCities.firstWhere(
    (e) => e.description == value,
    );

    setState(() {
    _selectedCities[index] = type.id;
    });

    _handleFieldChange(index, 'city', type);
    }
    ),
    ],
    ),
    SizedBox(height: 4),
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "District ",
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
    CustomDropdown.search(
    hintText: "Select District",
    items: filteredDistricts.isEmpty ? ["Select district first"] : filteredDistricts.map((e) => e.description).toList(),
    controller: _districtsControllers[index],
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
            return "Please select District";
          }
          return null;
        },
    onChanged: (value) {
    final type = filteredDistricts.firstWhere(
    (e) => e.description == value,
    );

    setState(() {
    _selectedDistricts[index] = type.id;
    });

    _handleFieldChange(index, 'district', type);
    }
    ),
    ],
    ),
    SizedBox(height: 4),
    Column(
    mainAxisSize: MainAxisSize.min,
    children: [
    const Row(
    children: [
    Padding(
    padding: EdgeInsets.only(left: 8),
    child: Text(
    "P.O Box ",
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
    name: "streetName_$index",
    controller: _streetNameControllers[index],
    onChanged: (value) => _handleFieldChange(index, 'streetName', value),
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
    SizedBox(height: 4),
    ],
    ),
    );
    }

    Widget _buildCollateralSummary() {
    // Calculate totals for collateral assets only
    final totalCollateralMarketValue = _collateralAssets.fold(0.0, (sum, asset) {
    if (asset['isCollateral'] == true) {
    return sum + (double.tryParse(asset['openMarketValue']?.toString() ?? '0') ?? 0.0);
    }
    return sum;
    });

    final totalCollateralForcedValue = _collateralAssets.fold(0.0, (sum, asset) {
    if (asset['isCollateral'] == true) {
    return sum + (double.tryParse(asset['forcedSaleValue']?.toString() ?? '0') ?? 0.0);
    }
    return sum;
    });

    // Calculate totals for all assets
    final totalAllMarketValue = _collateralAssets.fold(0.0, (sum, asset) {
    return sum + (double.tryParse(asset['openMarketValue']?.toString() ?? '0') ?? 0.0);
    });

    final totalAllForcedValue = _collateralAssets.fold(0.0, (sum, asset) {
    return sum + (double.tryParse(asset['forcedSaleValue']?.toString() ?? '0') ?? 0.0);
    });

    return Container(
    decoration: BoxDecoration(
    color: AppTheme.primaryColor,
    borderRadius: BorderRadius.circular(8),
    ),
    padding: EdgeInsets.all(16),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
    Text(
    "ASSETS SUMMARY",
    style: TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w900,
    color: AppTheme.wvWhite,
    ),
    ),
    SizedBox(height: 16),
    // Collateral Section
    Text(
    "Collateral Assets:",
    style: TextStyle(
    fontSize: 1,
    fontWeight: FontWeight.bold,
    color: AppTheme.wvWhite,
    ),
    ),
    SizedBox(height: 8),
    _buildSummaryRow("Total Open Market Value:", totalCollateralMarketValue),
    SizedBox(height: 4),
    _buildSummaryRow("Total Forced Sale Value:", totalCollateralForcedValue),
    SizedBox(height: 8),
    // All Assets Section
    Text(
    "All Assets:",
    style: TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: AppTheme.wvWhite,
    ),
    ),
    SizedBox(height: 8),
    _buildSummaryRow("Total Open Market Value:", totalAllMarketValue),
    SizedBox(height: 4),
    _buildSummaryRow("Total Forced Sale Value:", totalAllForcedValue),
    SizedBox(height: 8),
    Text(
    "* Forced sale value = Collateral Value × (Coverage Factor % / 100)",
    style: TextStyle(
    fontSize: 10,
    color: Colors.white,
    fontStyle: FontStyle.italic,
    ),
    ),
    ],
    ),
    );
    }

    Widget _buildSummaryRow(String label, double value) {
    return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Text(
    label,
    style: TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
    color: AppTheme.wvWhite,
    ),
    ),
    Text(
    "$currencySymbol ${formatNumber(value.toStringAsFixed(2))}",
    style: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: AppTheme.wvWhite,
    ),
    ),
    ],
    );
    }
  }