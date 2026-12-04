import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';

class ApplicationDropdowns {
  // final List<DropdownOption> purposeOfCredit;
  final List<DropdownOption> documentTypes;
  final List<DropdownOption> collateralTypes;
  final List<DropdownOption> collateralCategories;
  final List<DropdownOption> cities;
  final List<DropdownOption> districts;
  final List<DropdownOption> counties;
  final List<DropdownOption> creditTypes;
  final List<DropdownOption> countries;

  ApplicationDropdowns({
    // required this.purposeOfCredit,
    required this.documentTypes,
    required this.collateralTypes,
    required this.collateralCategories,
    required this.cities,
    required this.districts,
    required this.counties,
    required this.creditTypes,
    required this.countries
  });

  factory ApplicationDropdowns.fromJson(Map<String, dynamic> json) {
    return ApplicationDropdowns(
      // purposeOfCredit:(json['purposeOfCredit'] as List ?? []).map((e)=> DropdownOption.forPurposeOfCredit(e as Map<String,dynamic>)).toList(),
      documentTypes: (json['documentTypes'] as List ?? []).map((e)=> DropdownOption.forDocumentTypes(e as Map<String,dynamic>)).toList(),
      collateralTypes: (json['collateralTypes'] as List ?? []).map((e)=> DropdownOption.forCollateralTypes(e as Map<String,dynamic>)).toList(),
      collateralCategories: (json['collateralCategories'] as List ?? []).map((e)=> DropdownOption.forCollateralCategories(e as Map<String,dynamic>)).toList(),
      cities: (json['cities'] as List ?? []).map((e)=> DropdownOption.forCities(e as Map<String,dynamic>)).toList(),
      districts: (json['districts'] as List ?? []).map((e)=> DropdownOption.forDistricts(e as Map<String,dynamic>)).toList(),
      counties:(json['counties'] as List ?? []).map((e)=> DropdownOption.forCounties(e as Map<String,dynamic>)).toList(),
      countries:(json['countries'] as List ?? []).map((e)=> DropdownOption.forCountry(e as Map<String,dynamic>)).toList(),
      creditTypes:(json['creditTypes'] as List ?? []).map((e)=> DropdownOption.forCreditTypes(e as Map<String,dynamic>)).toList(),
    );
  }

  @override
  String toString() {
    return 'ApplicationDropdowns{documentTypes: $documentTypes, collateralTypes: $collateralTypes, collateralCategories: $collateralCategories, cities: $cities, districts: $districts, counties: $counties, creditTypes: $creditTypes, countries: $countries}';
  }
}