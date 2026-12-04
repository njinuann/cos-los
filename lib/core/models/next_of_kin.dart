class NextOfKin {
  String firstName;
  String middleName;
  String lastName;
  String relCode;
  String phoneNo;
  String email;
  String addrLine1;
  String addrLine2;
  String addrLine3;
  String addrLine4;
  String countryCode;
  String state;
  String city;
  String postCd;

  NextOfKin({
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.relCode,
    required this.phoneNo,
    required this.email,
    required this.addrLine1,
    required this.addrLine2,
    required this.addrLine3,
    required this.addrLine4,
    required this.countryCode,
    required this.state,
    required this.city,
    required this.postCd,
  });

  factory NextOfKin.fromJson(Map<String, dynamic> json) {
    return NextOfKin(
      firstName: json['FIRST_NAME']??"",
      middleName: json['MIDDLE_NAME'] ?? "",
      lastName: json['LAST_NAME'] ?? "",
      relCode: json['REL_CODE'] ?? "",
      phoneNo: json['PHONE_NO']  ?? "",
      email: json['EMAIL'] ?? "" ?? "",
      addrLine1: json['ADDR_LINE_1'] ?? "",
      addrLine2: json['ADDR_LINE_2']  ?? "",
      addrLine3: json['ADDR_LINE_3'] ?? "",
      addrLine4: json['ADDR_LINE_4'] ?? "",
      countryCode: json['COUNTRY_CODE'] ?? "",
      state: json['STATE']?? "",
      city: json['CITY']?? "",
      postCd: json['POST_CD']?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'FIRST_NAME': firstName,
      'MIDDLE_NAME': middleName,
      'LAST_NAME': lastName,
      'REL_CODE': relCode,
      'PHONE_NO': phoneNo,
      'EMAIL': email,
      'ADDR_LINE_1': addrLine1,
      'ADDR_LINE_2': addrLine2,
      'ADDR_LINE_3': addrLine3,
      'ADDR_LINE_4': addrLine4,
      'COUNTRY_CODE': countryCode,
      'STATE': state,
      'CITY': city,
      'POST_CD': postCd,
    };
  }
}
