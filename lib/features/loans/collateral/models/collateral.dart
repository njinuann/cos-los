import 'package:nawiriapp/features/loans/application/models/dropdown_option.dart';

class Collateral {
  DropdownOption? collateralCategoryOption;
  DropdownOption? collateralTypeOption;
  DropdownOption? stateOption;
  DropdownOption? cityOption;
  DropdownOption? districtOption;
  String collateralDesc;
  String collateralRef;
  String collateralCurrency;
  String marketValue;
  String forcedValue;
  String lendingPercentage;
  String addrLine1;
  // String city;
  // String state;
  String countryCode;
  // String districtCode;
  String collateralIssueDate;
  String collateralVerifiedDate;

  Collateral({
    this.collateralCategoryOption,
    this.collateralTypeOption,
    this.collateralDesc = '',
    this.collateralRef = '',
    this.collateralCurrency = '',
    this.marketValue = '',
    this.forcedValue = '',
    this.lendingPercentage = '',
    this.addrLine1 = '',
    this.cityOption,
    this.stateOption,
    this.countryCode = '',
    this.districtOption,
    this.collateralIssueDate = '',
    this.collateralVerifiedDate = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'collateralCategory': collateralCategoryOption?.id ?? '',
      'collateralTypeCode': collateralTypeOption?.id ?? '',
      'collateralDesc': collateralDesc,
      'collateralRef': collateralRef,
      'collateralCurrency': collateralCurrency,
      'marketValue': marketValue,
      'forcedValue': forcedValue,
      'lendingPercentage': lendingPercentage,
      'addrLine1': addrLine1,
      'city': cityOption?.id ?? '',
      'state': stateOption?.id ?? '',
      'countryCode': countryCode,
      'districtCode': districtOption?.id ?? '',
      'collateralIssueDate': collateralIssueDate,
      'collateralVerifiedDate': collateralVerifiedDate,
    };
  }
}