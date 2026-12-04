import 'package:flutter/material.dart';
import 'package:nawiriapp/core/config/appconfig_provider.dart';
import 'package:provider/provider.dart';

class DropdownDataHelper {
  final BuildContext context;

  DropdownDataHelper(this.context);

  AppConfigProvider get _appConfig => Provider.of<AppConfigProvider>(context, listen: false);

  List<Map<String, dynamic>> _getDropdownData(
      String type,
      List<Map<String, dynamic>> Function(List<dynamic>) transformer,
      [List<Map<String, dynamic>> defaultData = const[]]
      ) {
    try {
      final allData = _appConfig.dropdownOptions as List<dynamic>? ?? [];
      final typeData = allData.firstWhere(
            (item) => item['type'] == type,
        orElse: () => null,
      );

      if (typeData != null && typeData['values'] != null) {
        return transformer(typeData['values']);
      }
      return defaultData;
    } catch (e) {
      debugPrint('Error loading dropdown data for $type: $e');
      return defaultData;
    }
  }

  // Country data
  List<Map<String, dynamic>> get countries => _getDropdownData(
    'countries',
        (data) => data.map((country) => {
      "id": country['countryId'] as int,
      // "code": country['countryCode'] as String,
      "name": country['countryName'] as String,
      "phoneCode": country['countryPhoneCode'] as String,
    }).toList(),
    // _defaultCountries,
  );

  // Province data
  List<Map<String, dynamic>> get provinces => _getDropdownData(
    'provinces',
        (data) => data.map((province) => {
      "id": province['provinceId'] as int,
      "name": province['provinceName'] as String,
    }).toList(),
  );

  // District data
  List<Map<String, dynamic>> get districts => _getDropdownData(
    'districts',
        (data) => data.map((district) => {
      "id": district['districtId'] as int,
      "name": district['districtName'] as String,
          "provinceId": district['provinceId'] as int
    }).toList(),
  );

  // Sector data
  List<Map<String, dynamic>> get sectors => _getDropdownData(
    'sectors',
        (data) => data.map((sector) => {
      "id": sector['sectorId'] as int,
      "name": sector['sectorName'] as String,
      "districtId": sector['districtId'] as int
    }).toList(),
  );
  // Cell data
  List<Map<String, dynamic>> get cells => _getDropdownData(
    'cells',
        (data) => data.map((cell) => {
      "id": cell['cellId'] as int,
      "name": cell['cellName'] as String,
          "sectorId": cell['sectorId'] as int
    }).toList(),
  );

  // Village data
  List<Map<String, dynamic>> get villages => _getDropdownData(
    'village',
        (data) => data.map((village) => {
      "id": village['villageId'] as int,
      "name": village['villageName'] as String,
          "cellId": village['cellId'] as int
    }).toList(),
  );

  // Re-Financing Option data
  List<Map<String, dynamic>> get refinancingOptions => _getDropdownData(
    'refinancingOption',
        (data) => data.map((item) => {
      "id": item['id'] as int,
      "code": item['code'] as String,
      "name": item['name'] as String,
    }).toList(),
  );

// Customer Title data
  List<Map<String, dynamic>> get customerTitles => _getDropdownData(
    'title',
        (data) => data.map((gender) => {
      "id": gender['titleId'] as int,
      "name": gender['title'] as String,
    }).toList(),
    // _defaultGenders,
  );

  // Gender data
  List<Map<String, dynamic>> get genders => _getDropdownData(
    'gender',
        (data) => data.map((gender) => {
      "key": gender['genderKey'] as String,
      "name": gender['gender'] as String,
    }).toList(),
    _defaultGenders,
  );

  // Frequency data
  List<Map<String, dynamic>> get frequencies => _getDropdownData(
    'frequency',
        (data) => data.map((frequency) => {
      "key": frequency['frequencyKey'] as String,
      "name": frequency['frequency'] as String,
    }).toList(),
    _defaultFrequencies,
  );

  // Loan Purpose data
  List<Map<String, dynamic>> get loanPurposes => _getDropdownData(
    'reason',
        (data) => data.map((reason) => {
          "key": reason['reasonId'] as int,
          "code": reason['reasonCode'] as String,
          "category": reason['reasonCat'] as String,
          "name": reason['reason'] as String,
    }).toList(),
    // _defaultGenders,
  );

  // Opening reason data
  List<Map<String, dynamic>> get openingReasons => _getDropdownData(
    'reason',
        (data) => data.map((reason) => {
      "id": reason['reasonId'] as int,
      "code": reason['reasonCode'] as String,
      "category": reason['reasonCat'] as String,
      "name": reason['reason'] as String,
    }).toList(),
    // _defaultGenders,
  );

  // Education data
  List<Map<String, dynamic>> get educationLevels => _getDropdownData(
    'education',
        (data) => data.map((education) => {
      "id": education['educationId'] as int,
      "code": education['educationCode'] as String,
      "name": education['educationName'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Id Type data
  List<Map<String, dynamic>> get idTypes => _getDropdownData(
    'idType',
        (data) => data.map((idType) {
          final id = idType['idType'] as int;
          final customerType = idType['custType'] as int? ?? '';
          final length = idType['idLength']?.toString() ?? '';
          final name = idType['idName'] as String? ?? '';
          return{
            "id": id,
            "type": customerType,
            "length": length,
            "name": name,
          };
    }).toList(),
    // _defaultEducationLevels,
  );

  // District data
  List<Map<String, dynamic>> get documentTypes => _getDropdownData(
    'documentTypes',
        (data) => data.map((document) => {
          "id": document['documentTypeId'] as int,
          "code": document['documentTypeCode'] as String,
          "name": document['documentTypeName'] as String,
          "customerType": document['documentTypeCustomerType'] as String,
          "customerTypeDesc": document['documentTypeCustomerTypeDesc'] as String,
          "mandatoryFg": document['documentTypeMandatoryFg'] as String,
    }).toList(),
  );

  // Id Type data for mandate and next of Kin
  List<Map<String, dynamic>> get customIdTypes => _getDropdownData(
    'customIdType',
        (data) => data.map((idType) {
      final id = idType['idTypeId'] as int;
      final code = idType['idTypeCode'] as String;
      final name = idType['idTypeDescription'] as String? ?? '';
      return{
        "id": id,
        "code": code,
        "name": name,
      };
    }).toList(),
  );

  // Marital Status data
  List<Map<String, dynamic>> get maritalStatuses => _getDropdownData(
    'maritalStatus',
        (data) => data.map((maritalStatus) => {
      "key": maritalStatus['maritalKey'] as String,
      "name": maritalStatus['maritalStatus'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Nationality data
  List<Map<String, dynamic>> get nationalities => _getDropdownData(
    'nationality',
        (data) => data.map((nationality) => {
      "id": nationality['nationalityId'] as int,
      "name": nationality['nationality'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Customer projects
  List<Map<String, dynamic>> get projects => _getDropdownData(
    'projects',
        (data) => data.map((groupCustomerType) => {
      "id": groupCustomerType['id'] as int,
      "name": groupCustomerType['description'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Personal Customer Type data
  List<Map<String, dynamic>> get personalCustomerTypes => _getDropdownData(
    'personalCustomerType',
        (data) => data.map((personalCustomerType) => {
      "id": personalCustomerType['custTyId'] as int,
      "type": personalCustomerType['custTy'] as String,
      "category": personalCustomerType['custCat'] as String,
      "name": personalCustomerType['custTyDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Group Customer Type data
  List<Map<String, dynamic>> get groupCustomerTypes => _getDropdownData(
    'groupCustomerType',
        (data) => data.map((groupCustomerType) => {
          "id": groupCustomerType['custTyId'] as int,
          "type": groupCustomerType['custTy'] as String,
          "category": groupCustomerType['custCat'] as String,
          "name": groupCustomerType['custTyDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Group Roles data
  List<Map<String, dynamic>> get groupRoles => _getDropdownData(
    'groupRole',
        (data) => data.map((groupRole) => {
      "id": groupRole['educationId'] as int,
      "code": groupRole['educationCode'] as String,
      "name": groupRole['educationName'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Property Type data
  List<Map<String, dynamic>> get propertyTypes => _getDropdownData(
    'propertyTypes',
        (data) => data.map((property) => {
      "id": property['propertyId'] as int,
      "name": property['propertyDEsc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Property Type data
  List<Map<String, dynamic>> get collaborationLevels => _getDropdownData(
    'collaborationLevels',
        (data) => data.map((collaboration) => {
      "key": collaboration['refKey'] as String,
      "name": collaboration['refDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Relation data
  List<Map<String, dynamic>> get relationships => _getDropdownData(
    'relations',
        (data) => data.map((relation) => {
      "id": relation['relId'] as int,
      "name": relation['relDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Relation data
  List<Map<String, dynamic>> get socialEconomics => _getDropdownData(
    'socialEcon',
        (data) => data.map((social) => {
      "id": social['id'] as int,
      "name": social['description'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Address Type data
  List<Map<String, dynamic>> get addressTypes => _getDropdownData(
    'addressType',
        (data) => data.map((addressType) => {
      "id": addressType['addressTypeId'] as int,
      "type": addressType['type'] as int,
      "address": addressType['address'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Tax data
  List<Map<String, dynamic>> get taxTypes => _getDropdownData(
    'tax',
        (data) => data.map((tax) => {
      "id": tax['taxId'] as int,
      "name": tax['taxDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  List<Map<String, dynamic>> get taxStatuses => _getDropdownData(
    'tax',
        (data) => data.map((taxStatus) => {
          "id": taxStatus['taxId'] as int,
          "name": taxStatus['taxDesc'] as String,
    }).toList(),
  );

  List<Map<String, dynamic>> get taxGroups => _getDropdownData(
    'taxGroups',
        (data) => data.map((taxStatus) => {
          "id": taxStatus['taxId'] as int,
          "code": taxStatus['taxCode'] as String,
          "name": taxStatus['taxDesc'] as String,
    }).toList(),
  );

  List<Map<String, dynamic>> get sourceFunds => _getDropdownData(
    'sourceFunds',
        (data) => data.map((taxStatus) => {
      "id": taxStatus['sourceId'] as int,
      "type": taxStatus['sourceType'] as String,
      "name": taxStatus['sourceDesc'] as String,
    }).toList(),
  );

  List<Map<String, dynamic>> get taxExemptRefs => _getDropdownData(
    'taxExempts',
        (data) => data.map((taxExemptRefs) => {
      "id": taxExemptRefs['taxExemptRefId'] as int,
      "code": taxExemptRefs['taxExemptRefCode'] as String,
      "name": taxExemptRefs['taxExemptRefName'] as String,
    }).toList(),
  );

  List<Map<String, dynamic>> get risks => _getDropdownData(
    'risks',
        (data) => data.map((taxExemptRefs) => {
          "id": taxExemptRefs['riskId'] as int,
          "code": taxExemptRefs['riskCode'] as String,
          "category": taxExemptRefs['riskCategory'] as String,
          "name": taxExemptRefs['riskName'] as String,
    }).toList(),
  );

  List<Map<String, dynamic>> get customerSegments => _getDropdownData(
    'customerSegments',
        (data) => data.map((customerSegment) => {
      "id": customerSegment['segmentId'] as int,
      "type": customerSegment['segmentType'] as String,
      "name": customerSegment['segmentName'] as String,
    }).toList(),
  );

  List<Map<String, dynamic>> get customerMarketCampaigns => _getDropdownData(
    'marketCampaign',
        (data) => data.map((campaign) => {
      "id": campaign['campaignId'] as int,
      "code": campaign['campaignCode'] as String,
      "name": campaign['campaignDesc'] as String,
    }).toList(),
  );

  // Currency data
  List<Map<String, dynamic>> get currencies => _getDropdownData(
    'currency',
        (data) => data.map((currency) => {
          "id": currency['currencyId'] as int,
          "code": currency['currencyCode'] as String,
          "isoCode": currency['currencyIsoCode'] as String,
          "name": currency['currencyName'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Collateral Assets data
  List<Map<String, dynamic>> get collateralAssets => _getDropdownData(
    'collateral',
        (data) => data.map((collateral) => {
          "id": collateral['collateralTypeId'] as int,
          "code": collateral['collateralTypeCode'] as int,
          "name": collateral['collateralTypeDesc'] as String,
          "catCode": collateral['collateralCatCode'] as String,
          "lendingPct": collateral['lendingPct'] as int,
          // "unitCode": collateral['measuringUnitCode'] ?  as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Industry data
  List<Map<String, dynamic>> get industries => _getDropdownData(
    'industry',
        (data) => data.map((industry) => {
          "id": industry['industryId'] as int,
          "code": industry['industryCode'] as String,
          "name": industry['industryDesc'] as String,
          "descLocal": industry['industryDescLocal'] as String,
          "level": industry['industryLevel'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Insurance data
  List<Map<String, dynamic>> get insurances => _getDropdownData(
    'insurance',
        (data) => data.map((insurance) => {
          "key": insurance['refKey'] as String,
          "name": insurance['refDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Language data
  List<Map<String, dynamic>> get languages => _getDropdownData(
    'language',
        (data) => data.map((education) => {
      "id": education['langId'] as int,
      "code": education['langCd'] as String,
      "name": education['langDesc'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Income Type data
  List<Map<String, dynamic>> get incomeTypes => _getDropdownData(
    'education',
        (data) => data.map((education) => {
      "id": education['educationId'] as int,
      "code": education['educationCode'] as String,
      "name": education['educationName'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Expense Business Type data
  List<Map<String, dynamic>> get expenseBusinessTypes => _getDropdownData(
    'education',
        (data) => data.map((education) => {
      "id": education['educationId'] as int,
      "code": education['educationCode'] as String,
      "name": education['educationName'] as String,
    }).toList(),
    // _defaultEducationLevels,
  );

  // Current Assets
  List<Map<String, dynamic>> get currentAssets => _getDropdownData(
    'currentAssets',
        (data) => data.map((currentAsset) => {
      "id": currentAsset['id'] as int,
      "code": currentAsset['code'] as String,
      "name": currentAsset['name'] as String,
    }).toList(),
  );
  // Fixed Assets
  List<Map<String, dynamic>> get fixedAssets => _getDropdownData(
    'fixedAssets',
        (data) => data.map((fixedAsset) => {
      "id": fixedAsset['id'] as int,
      "code": fixedAsset['code'] as String,
      "name": fixedAsset['name'] as String,
    }).toList(),
  );
  // Short Terms Assets
  List<Map<String, dynamic>> get shortTerms => _getDropdownData(
    'shortTerm',
        (data) => data.map((shortTerm) => {
      "id": shortTerm['id'] as int,
      "code": shortTerm['code'] as String,
      "name": shortTerm['name'] as String,
    }).toList(),
  );
  // Long Term Assets
  List<Map<String, dynamic>> get longTerms => _getDropdownData(
    'longTerm',
        (data) => data.map((longTerm) => {
      "id": longTerm['id'] as int,
      "code": longTerm['code'] as String,
      "name": longTerm['name'] as String,
    }).toList(),
  );
  // Financials
  List<Map<String, dynamic>> get financials => _getDropdownData(
    'financials',
        (data) => data.map((financial) => {
      "id": financial['id'] as int,
      "code": financial['code'] as String,
      "name": financial['name'] as String,
    }).toList(),
  );

  // Default data
  static final _defaultCountries = [
    {"id": 668, "code": "RW", "name": "Rwanda", "phoneCode": "+250"},
  ];

  static final _defaultGenders = [
    {"key": "M", "name": "Male"},
    {"key": "F", "name": "Female"},
  ];

  static final _defaultFrequencies = [
    {"key": "D", "name": "Daily"}, // DOM, H
    {"key": "W", "name": "Weekly"},
    {"key": "M", "name": "Monthly"},
    {"key": "Q", "name": "Quarterly"},
    {"key": "Y", "name": "Yearly"},
  ];


  // Simple string lists
  List<String> get countryNames => countries.map((c) => c['name'].toString()).toList();
  List<String> get genderNames => genders.map((g) => g['name'].toString()).toList();
  List<String> get educationLevelNames => educationLevels.map((e) => e['name'].toString()).toList();
}