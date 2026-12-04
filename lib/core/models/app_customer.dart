import 'dart:convert';

import 'package:nawiriapp/features/loans/collateral/models/collateral.dart';

import '../constants/Constants.dart';
import 'next_of_kin.dart';

class AppCustomer {
  String action;
  String status;
  String nationality;
  String document;
  String maritalStatus;
  int districtSelection;
  String state;
  String rightThumbTemplate;
  String spouseName;
  String lastName;
  String firstDeposit;
  String firstName;
  String district;
  String openingReason;
  int taxExemptTypeSelection;
  String nationalID;
  String emailAddress;
  String country;
  String dob;
  String gender;
  String middleName;
  String propertyType;
  int industryTypeSelection;
  int citySelection;
  String addressFromDate;
  String idImageFront;
  String idImageBack;
  String taxIDNumber;
  String poBox;
  int marketingReasonSelection;
  String industry;
  String nationalIDIssueDt;
  String taxExemptType;
  String leftThumbTemplate;
  String addressType;
  String marketingReason;
  String currentHome;
  String mobilePhone;
  int stateSelection;
  int openingReasonSelection;
  String city;
  String title;
  int addressTypeSelection;
  int countrySelection;
  int propertyTypeSelection;
  String photo;
  String signature;
  String idType;
  String documentType;
  String businessAddress;
  String businessDescription;
  // List<Collateral> collaterals;
  List<NextOfKin>? nextOfKins;
  String microLoanProduct;
  String creditControlLimit;

  AppCustomer({
    required this.action,
    required this.status,
    required this.nationality,
    required this.document,
    required this.maritalStatus,
    required this.districtSelection,
    required this.state,
    required this.rightThumbTemplate,
    required this.spouseName,
    required this.lastName,
    required this.firstDeposit,
    required this.firstName,
    required this.district,
    required this.openingReason,
    required this.taxExemptTypeSelection,
    required this.nationalID,
    required this.emailAddress,
    required this.country,
    required this.dob,
    required this.gender,
    required this.middleName,
    required this.propertyType,
    required this.industryTypeSelection,
    required this.citySelection,
    required this.addressFromDate,
    required this.idImageFront,
    required this.idImageBack,
    required this.taxIDNumber,
    required this.poBox,
    required this.marketingReasonSelection,
    required this.industry,
    required this.nationalIDIssueDt,
    required this.taxExemptType,
    required this.leftThumbTemplate,
    required this.addressType,
    required this.marketingReason,
    required this.currentHome,
    required this.mobilePhone,
    required this.stateSelection,
    required this.openingReasonSelection,
    required this.city,
    required this.title,
    required this.addressTypeSelection,
    required this.countrySelection,
    required this.propertyTypeSelection,
    required this.photo,
    required this.signature,
    required this.idType,
    required this.documentType,
    required this.businessAddress,
    required this.businessDescription,
    // required this.collaterals,
    required this.nextOfKins,
    required this.microLoanProduct,
    required this.creditControlLimit,
  });

  factory AppCustomer.fromJson(Map<String, dynamic> json) {
    var recSt = json['REC_ST'];
    List<dynamic> jsonData = jsonDecode(json['COLLATERAL']);
    List<dynamic> nextOfKinJson = jsonDecode(json['NEXT_OF_KIN']);
    String status;
    switch (recSt) {
      case "S":
        {
          status = "SUBMITTED";
        }
        break;

      case "N":
        {
          status = "SANCTIONED";
        }
        break;

      case "Z":
        {
          status = "AUTHORIZED";
        }
        break;

      case "A":
        {
          status = "APPROVED";
        }
        break;
      case "R":
        {
          status = "RTO";
        }
        break;

      default:
        {
          status = "DECLINED";
        }
        break;
    }
    return AppCustomer(
      action: json['ACTION'],
      nationality: json[Constants.NATIONALITY] ?? "",
      document: json['DOCUMENT'] ?? "",
      maritalStatus: json[Constants.MARITAL_STATUS],
      districtSelection: json[Constants.DISTRICT_SELECTION] ?? 0,
      state: json[Constants.STATE],
      rightThumbTemplate: json[Constants.RIGHT_THUMB_TEMPLATE] ?? "",
      spouseName: json[Constants.SPOUSE_NAME],
      lastName: json[Constants.LAST_NAME],
      firstDeposit: json[Constants.FIRST_DEPOSIT],
      firstName: json[Constants.FIRST_NAME],
      district: json[Constants.DISTRICT],
      openingReason: json[Constants.OPENING_REASON],
      taxExemptTypeSelection: json[Constants.TAX_EXEMPT_TYPE_SELECTION] ?? 0,
      nationalID: json[Constants.NATIONAL_ID],
      emailAddress: json[Constants.EMAIL_ADDRESS] ?? "",
      country: json[Constants.COUNTRY] ?? "",
      dob: json[Constants.DOB],
      gender: json[Constants.GENDER],
      middleName: json[Constants.MIDDLE_NAME] ?? "",
      propertyType: json[Constants.PROPERTY_TYPE],
      industryTypeSelection: json[Constants.INDUSTRY_TYPE_SELECTION] ?? 0,
      citySelection: json[Constants.CITY_SELECTION] ?? 0,
      addressFromDate: json[Constants.ADDRESS_FROM_DATE],
      idImageFront: json[Constants.ID_IMAGE_FRONT] ?? "",
      idImageBack: json[Constants.ID_IMAGE_BACK] ?? "",
      taxIDNumber: json[Constants.TAX_ID_NUMBER] ?? "",
      poBox: json[Constants.PO_BOX] ?? "",
      marketingReasonSelection: json[Constants.MARKETING_REASON_SELECTION] ?? 0,
      industry: json[Constants.INDUSTRY],
      nationalIDIssueDt: json[Constants.NATIONAL_ID_ISSUE_DT],
      taxExemptType: json[Constants.TAX_EXEMPT_TYPE],
      leftThumbTemplate: json[Constants.LEFT_THUMB_TEMPLATE] ?? "",
      addressType: json[Constants.ADDRESS_TYPE],
      marketingReason: json[Constants.MARKETING_REASON],
      currentHome: json[Constants.CURRENT_HOME],
      mobilePhone: json[Constants.MOBILE_PHONE],
      stateSelection: json[Constants.STATE_SELECTION] ?? 0,
      openingReasonSelection: json[Constants.OPENING_REASON_SELECTION] ?? 0,
      city: json[Constants.CITY] ?? "",
      title: json[Constants.TITLE],
      addressTypeSelection: json[Constants.ADDRESS_TYPE_SELECTION] ?? 0,
      countrySelection: json[Constants.COUNTRY_SELECTION] ?? 0,
      propertyTypeSelection: json[Constants.PROPERTY_TYPE_SELECTION] ?? 0,
      photo: json[Constants.PHOTO] ?? "",
      signature: json[Constants.SIGNATURE] ?? "",
      idType: json[Constants.ID_TYPE],
      documentType: json['DOCUMENT_TYPE'] ?? "",
      status: status,
      businessAddress: json['CUSTOM_LOCATION_2'] ?? "",
      businessDescription: json['CUSTOM_LOCATION_3'] ?? "",
      // collaterals:jsonData.map((data) => Collateral.fromJson(data)).toList(),
      nextOfKins: nextOfKinJson.map((data) => NextOfKin?.fromJson(data)).toList(),
      microLoanProduct:json['MICRO_LOAN_PRODUCT'] ?? "",
      creditControlLimit: json['CTRL_CR_LIMIT'] ?? "",
    );
  }

  // Map toJson() => {
  //   'ACTION': action,
  //   Constants.NATIONALITY :nationality,
  //   'DOCUMENT' : document,
  //   Constants.MARITAL_STATUS : maritalStatus,
  //   Constants.DISTRICT_SELECTION: districtSelection,
  //   Constants.STATE : state,
  //   Constants.SPOUSE_NAME: spouseName,
  //   Constants.LAST_NAME : lastName,
  //   Constants.FIRST_DEPOSIT : firstDeposit,
  //   Constants.FIRST_NAME : firstName,
  //   Constants.DISTRICT: district,
  //   Constants.OPENING_REASON: openingReason,
  //   Constants.TAX_EXEMPT_TYPE: taxExemptTypeSelection,
  //   nationalID: json[Constants.NATIONAL_ID],
  //   emailAddress: json[Constants.EMAIL_ADDRESS],
  //   country: json[Constants.COUNTRY],
  //   dob: json[Constants.DOB],
  //   gender: json[Constants.GENDER],
  //   middleName: json[Constants.MIDDLE_NAME],
  //   propertyType: json[Constants.PROPERTY_TYPE],
  //   industryTypeSelection: json[Constants.INDUSTRY_TYPE_SELECTION] ?? 0,
  //   citySelection: json[Constants.CITY_SELECTION] ?? 0,
  //   addressFromDate: json[Constants.ADDRESS_FROM_DATE],
  //   idImageFront: json[Constants.ID_IMAGE_FRONT],
  //   idImageBack: json[Constants.ID_IMAGE_BACK],
  //   taxIDNumber: json[Constants.TAX_ID_NUMBER],
  //   poBox: json[Constants.PO_BOX],
  //   marketingReasonSelection: json[Constants.MARKETING_REASON_SELECTION] ?? 0,
  //   industry: json[Constants.INDUSTRY],
  //   nationalIDIssueDt: json[Constants.NATIONAL_ID_ISSUE_DT],
  //   taxExemptType: json[Constants.TAX_EXEMPT_TYPE],
  //   leftThumbTemplate: json[Constants.LEFT_THUMB_TEMPLATE] ?? "",
  //   addressType: json[Constants.ADDRESS_TYPE],
  //   marketingReason: json[Constants.MARKETING_REASON],
  //   currentHome: json[Constants.CURRENT_HOME],
  //   mobilePhone: json[Constants.MOBILE_PHONE],
  //   stateSelection: json[Constants.STATE_SELECTION] ?? 0,
  //   openingReasonSelection: json[Constants.OPENING_REASON_SELECTION] ?? 0,
  //   city: json[Constants.CITY] ?? "",
  //   title: json[Constants.TITLE],
  //   addressTypeSelection: json[Constants.ADDRESS_TYPE_SELECTION] ?? 0,
  //   countrySelection: json[Constants.COUNTRY_SELECTION] ?? 0,
  //   propertyTypeSelection: json[Constants.PROPERTY_TYPE_SELECTION] ?? 0,
  //   photo: json[Constants.PHOTO],
  //   signature: json[Constants.SIGNATURE],
  //   idType: json[Constants.ID_TYPE],
  //   documentType: json['DOCUMENT_TYPE'] ?? "",
  //     : status,
  // };
}
