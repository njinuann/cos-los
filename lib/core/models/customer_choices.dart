class CustomerChoice {
  final List<String> maritalStatuses;
  final List<String> districts;
  final String responseCode;
  final List<String> states;
  final List<String> countries;
  final List<String> industries;
  final List<String> cities;
  final List<String> documentTypes;
  final List<String> marketingReasons;
  final List<String> genders;
  final List<String> taxExemptTypes;
  final List<String> nationalities;
  final List<String> propertyTypes;
  final String operation;
  final List<String> addressTypes;
  final List<String> titles;
  final List<String> openingReasons;
  final List<String> relationshipTypes;
  final List<String> collateralTypes;
  final List<CollateralTypes>? collaterals;
  final List<String>? loanProducts;

  CustomerChoice(
      {required this.maritalStatuses,
      required this.districts,
      required this.responseCode,
      required this.states,
      required this.countries,
      required this.industries,
      required this.cities,
      required this.documentTypes,
      required this.marketingReasons,
      required this.genders,
      required this.taxExemptTypes,
      required this.nationalities,
      required this.propertyTypes,
      required this.operation,
      required this.addressTypes,
      required this.titles,
      required this.openingReasons,
      required this.collateralTypes,
      required this.relationshipTypes, required this.collaterals,
      required this.loanProducts});

  factory CustomerChoice.fromJson(Map<String, dynamic> json) {
    return CustomerChoice(
      collaterals: (json['COLLATERAL_TYPES'] as List<dynamic>)
          .map((item) => CollateralTypes.fromJson(item))
          .toList(),
      maritalStatuses: (json['MARITAL_STATUSES'] as List<dynamic>)
          .map((item) => MaritalStatus.fromJson(item).maritalStatus)
          .toList(),
      districts: (json['DISTRICTS'] as List<dynamic>)
          .map((item) => District.fromJson(item).district)
          .toList(),
      responseCode: json['RESPONSE_CODE'] as String,
      states: (json['STATES'] as List<dynamic>)
          .map((item) => S_tate.fromJson(item).s_tate)
          .toList(),
      countries: (json['COUNTRIES'] as List<dynamic>)
          .map((item) => Country.fromJson(item).country)
          .toList(),
      industries: (json['INDUSTRIES'] as List<dynamic>)
          .map((item) => Industry.fromJson(item).industry)
          .toList(),
      cities: (json['CITIES'] as List<dynamic>)
          .map((item) => City.fromJson(item).city)
          .toList(),
      documentTypes: (json['DOCUMENT_TYPES'] as List<dynamic>)
          .map((item) => DocumentType.fromJson(item).documentType)
          .toList(),
      marketingReasons: (json['MARKETING_REASONS'] as List<dynamic>)
          .map((item) => MarketingReason.fromJson(item).marketingReason)
          .toList(),
      genders: (json['GENDERS'] as List<dynamic>)
          .map((item) => Gender.fromJson(item).gender)
          .toList(),
      taxExemptTypes: (json['TAX_EXEMPT_TYPES'] as List<dynamic>)
          .map((item) => TaxExemptType.fromJson(item).taxExemptType)
          .toList(),
      nationalities: (json['NATIONALITIES'] as List<dynamic>)
          .map((item) => Nationality.fromJson(item).nationality)
          .toList(),
      propertyTypes: (json['PROPERTY_TYPES'] as List<dynamic>)
          .map((item) => PropertyType.fromJson(item).propertyType)
          .toList(),
      operation: json['OPERATION'] as String,
      addressTypes: (json['ADDRESS_TYPES'] as List<dynamic>)
          .map((item) => AddressType.fromJson(item).addressType)
          .toList(),
      titles: (json['TITLES'] as List<dynamic>)
          .map((item) => Title.fromJson(item).title)
          .toList(),
      openingReasons: (json['OPENING_REASONS'] as List<dynamic>)
          .map((item) => OpeningReason.fromJson(item).reason)
          .toList(),
      collateralTypes: (json['COLLATERAL_TYPES'] as List<dynamic>)
          .map((item) => CollateralTypes.fromJson(item).code)
          .toList(),
      relationshipTypes: (json['RELATIONSHIP_TYPES'] as List<dynamic>)
          .map((item) => RelationshipTypes.fromJson(item).code)
          .toList(),
      loanProducts: (json['MICRO_LOAN_PRODUCTS'] as List<dynamic>)
          .map((item) => LoanProducts.fromJson(item).product)
          .toList(),
    );
  }
}

class MaritalStatus {
  final String maritalStatus;

  MaritalStatus({
    required this.maritalStatus,
  });

  factory MaritalStatus.fromJson(Map<String, dynamic> json) {
    return MaritalStatus(
      maritalStatus: json['MARITAL_STATUS'] as String,
    );
  }
}

class District {
  final String district;

  District({
    required this.district,
  });

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      district: json['DISTRICT'] as String,
    );
  }
}

class S_tate {
  final String s_tate;

  S_tate({
    required this.s_tate,
  });

  factory S_tate.fromJson(Map<String, dynamic> json) {
    return S_tate(
      s_tate: json['STATE'] as String,
    );
  }
}

class Country {
  final String country;

  Country({
    required this.country,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      country: json['COUNTRY'] as String,
    );
  }
}

class Industry {
  final String industry;

  Industry({
    required this.industry,
  });

  factory Industry.fromJson(Map<String, dynamic> json) {
    return Industry(
      industry: json['INDUSTRY'] as String,
    );
  }
}

class City {
  final String city;

  City({
    required this.city,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      city: json['CITY'] as String,
    );
  }
}

class DocumentType {
  final String documentType;

  DocumentType({
    required this.documentType,
  });

  factory DocumentType.fromJson(Map<String, dynamic> json) {
    return DocumentType(
      documentType: json['DOCUMENT_TYPE'] ?? " ",
    );
  }
}

class MarketingReason {
  final String marketingReason;

  MarketingReason({
    required this.marketingReason,
  });

  factory MarketingReason.fromJson(Map<String, dynamic> json) {
    return MarketingReason(
      marketingReason: json['MARKETING_REASON'] as String,
    );
  }
}

class Gender {
  final String gender;

  Gender({
    required this.gender,
  });

  factory Gender.fromJson(Map<String, dynamic> json) {
    return Gender(
      gender: json['GENDER'] as String,
    );
  }
}

class TaxExemptType {
  final String taxExemptType;

  TaxExemptType({
    required this.taxExemptType,
  });

  factory TaxExemptType.fromJson(Map<String, dynamic> json) {
    return TaxExemptType(
      taxExemptType: json['TAX_EXEMPT_TYPE'] as String,
    );
  }
}

class Nationality {
  final String nationality;

  Nationality({
    required this.nationality,
  });

  factory Nationality.fromJson(Map<String, dynamic> json) {
    return Nationality(
      nationality: json['NATIONALITY'] as String,
    );
  }
}

class PropertyType {
  final String propertyType;

  PropertyType({
    required this.propertyType,
  });

  factory PropertyType.fromJson(Map<String, dynamic> json) {
    return PropertyType(
      propertyType: json['PROPERTY_TYPE'] as String,
    );
  }
}

class AddressType {
  final String addressType;

  AddressType({
    required this.addressType,
  });

  factory AddressType.fromJson(Map<String, dynamic> json) {
    return AddressType(
      addressType: json['ADDRESS_TYPE'] as String,
    );
  }
}

class Title {
  final String title;

  Title({
    required this.title,
  });

  factory Title.fromJson(Map<String, dynamic> json) {
    return Title(
      title: json['TITLE'] as String,
    );
  }
}

class OpeningReason {
  final String reason;

  OpeningReason({
    required this.reason,
  });

  factory OpeningReason.fromJson(Map<String, dynamic> json) {
    return OpeningReason(
      reason: json['OPENING_REASON'] as String,
    );
  }
}

class CollateralTypes {
  final String code;
  final String description;

  CollateralTypes({required this.code, required this.description});

  factory CollateralTypes.fromJson(Map<String, dynamic> json) {
    return CollateralTypes(
        code: json['COLLATERAL_CODE'] as String,
        description: json['COLLATERAL_DESC']);
  }
}

class LoanProducts {
  final String product;

  LoanProducts({
    required this.product,
  });

  factory LoanProducts.fromJson(Map<String, dynamic> json) {
    return LoanProducts(
      product: json['PRODUCT'] as String,
    );
  }
}

class RelationshipTypes {
  final String code;
  final String description;

  RelationshipTypes({required this.code, required this.description});

  factory RelationshipTypes.fromJson(Map<String, dynamic> json) {
    return RelationshipTypes(
        code: json['RELATIONSHIP_CODE'] as String,
        description: json['RELATIONSHIP_DESC']);
  }
}
