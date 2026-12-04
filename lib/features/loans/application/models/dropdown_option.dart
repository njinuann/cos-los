class DropdownOption {
  final String id;
  final String description;
  String? parentId;

  DropdownOption({
    required this.id,
    required this.description,
    this.parentId,
  });

  factory DropdownOption.fromJson(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['id'],
      description: json['description'],
    );
  }

  factory DropdownOption.forPurposeOfCredit(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['code'],
      description: json['description'],
    );
  }

  factory DropdownOption.forDocumentTypes(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['documentType'],
      description: json['documentTypeDescription'],
    );
  }

  factory DropdownOption.forCollateralTypes(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['collateralCode'],
      description: json['collateralDescription'],
      parentId: json['collateralCategoryCode'],
    );
  }

  factory DropdownOption.forCollateralCategories(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['collateralCategoryCode'],
      description: json['collateralCategoryDescription'],
    );
  }

  factory DropdownOption.forCities(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['cityId'],
      description: json['cityDescription'],
      parentId: json['stateId'],
    );
  }

  factory DropdownOption.forDistricts(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['districtId'],
      description: json['districtDescription'],
      parentId: json['cityId'],
    );
  }

  factory DropdownOption.forCounties(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['stateId'],
      description: json['stateDescription'],
      parentId: json['countryId'],
    );
  }

  factory DropdownOption.forCountry(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['countryId'],
      description: json['countryDescription'],
    );
  }

  factory DropdownOption.forCreditTypes(Map<String, dynamic> json) {
    return DropdownOption(
      id: json['creditTypeId'],
      description: json['creditTypeDescription'],
    );
  }

  @override
  String toString() {
    return 'DropdownOption{id: $id, description: $description, parentId: $parentId}';
  }
}