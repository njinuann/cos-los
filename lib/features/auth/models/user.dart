class User {
  final int id;
  final String username;
  final String name;
  final List<UserRole> roles;
  final UserDetails details;
  UserRole? _activeRole;

  User({
    required this.id,
    required this.username,
    required this.name,
    required this.roles,
    required this.details,
    UserRole? activeRole,
  }): _activeRole = activeRole ?? (roles.isNotEmpty ? roles.first : null);

  // Getter for active role
  UserRole? get activeRole => _activeRole;

  // Setter for active role with validation
  set activeRole(UserRole? role) {
    if (role != null && !roles.contains(role)) {
      throw ArgumentError('The role must be one of the user\'s assigned roles');
    }
    _activeRole = role;
  }

  // Method to set active role by businessRoleId
  void setActiveRoleById(int businessRoleId) {
    final role = roles.firstWhere(
          (r) => r.businessRoleId == businessRoleId,
      orElse: () => throw ArgumentError('Role with ID $businessRoleId not found'),
    );
    activeRole = role;
  }

  factory User.fromJson(Map<String, dynamic> json) {
    final roles = (json['roles'] as List<dynamic>?)
        ?.map((role) => UserRole.fromJson(role as Map<String, dynamic>))
        .toList() ??
        [];

    // Try to find CREDIT OFFICER role first, This Temporary since we don't have the Multi roles functionality yet
    UserRole? initialActiveRole;
    if (roles.isNotEmpty) {
      initialActiveRole = roles.firstWhere(
            (r) => r.businessRoleId == 1276, // CREDIT OFFICER
        orElse: () => roles.first,
      );
    }

    return User(
      id: json['userId'] as int,
      username: json['userName'] as String,
      name: json['name'] as String,
      roles: (json['roles'] as List<dynamic>?)
          ?.map((role) => UserRole.fromJson(role as Map<String, dynamic>))
          .toList() ?? [],
      details: UserDetails.fromJson(
          json['otherDetails'] as Map<String, dynamic>? ?? {}),
      activeRole: initialActiveRole,
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': id,
    'userName': username,
    'name': name,
    'roles': roles.map((role) => role.toJson()).toList(),
    'otherDetails': details.toJson(),
  };

  String get fullName => details.fullName;
  String get jobTitle => details.jobTitle;
  String get businessUnit => details.businessUnitName;
  bool get isLocked => details.lockedFlag == 'Y';
  bool get allowsMultiLogin => details.multiLoginFlag == 'Y';
}

class UserRole {
  final int buId;
  final int buRoleId;
  final int businessRoleId;
  final String businessRoleName;
  final String businessUnitName;
  final int userRoleId;

  UserRole({
    required this.buId,
    required this.buRoleId,
    required this.businessRoleId,
    required this.businessRoleName,
    required this.businessUnitName,
    required this.userRoleId,
  });

  factory UserRole.fromJson(Map<String, dynamic> json) {
    return UserRole(
      buId: json['buId'] as int,
      buRoleId: json['buRoleId'] as int,
      businessRoleId: json['businessRoleId'] as int,
      businessRoleName: json['businessRoleName'] as String,
      businessUnitName: json['businessUnitName'] as String,
      userRoleId: json['userRoleId'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'buId': buId,
    'buRoleId': buRoleId,
    'businessRoleId': businessRoleId,
    'businessRoleName': businessRoleName,
    'businessUnitName': businessUnitName,
    'userRoleId': userRoleId,
  };
}

class UserDetails {
  final String firstName;
  final String lastName;
  final String? preferredName;
  final String lockedFlag;
  final String multiLoginFlag;
  final DateTime? lastLoginTs;
  final String fullName;
  final String jobTitle;
  final String businessUnitName;
  final String businessUnitCode;
  final int businessUnitId;
  final DateTime? processingDate;
  final DateTime? loginDateTime;
  final String? sysUserId;

  UserDetails({
    required this.firstName,
    required this.lastName,
    this.preferredName,
    required this.lockedFlag,
    required this.multiLoginFlag,
    this.lastLoginTs,
    required this.fullName,
    required this.jobTitle,
    required this.businessUnitName,
    required this.businessUnitCode,
    required this.businessUnitId,
    this.processingDate,
    this.loginDateTime,
    this.sysUserId,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      preferredName: json['relOfficerPrefName'] as String?,
      lockedFlag: json['lockedFlag'] as String? ?? 'N',
      multiLoginFlag: json['multiLoginFlag'] as String? ?? 'N',
      lastLoginTs: json['lastLoginTs'] != null
          ? DateTime.parse(json['lastLoginTs'] as String)
          : null,
      fullName: json['fullName'] as String,
      jobTitle: json['jobTitle'] as String,
      businessUnitName: json['businessUnitName'] as String,
      businessUnitCode: json['businessUnitCode'] as String,
      businessUnitId: json['businessUnitId'] as int,
      processingDate: json['processingDate'] != null
          ? DateTime.parse(json['processingDate'] as String)
          : null,
      loginDateTime: json['loginDateTime'] != null
          ? DateTime.parse(json['loginDateTime'] as String)
          : null,
      sysUserId: json['sysUserId'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'relOfficerPrefName': preferredName,
    'lockedFlag': lockedFlag,
    'multiLoginFlag': multiLoginFlag,
    'lastLoginTs': lastLoginTs?.toIso8601String(),
    'fullName': fullName,
    'jobTitle': jobTitle,
    'businessUnitName': businessUnitName,
    'businessUnitCode': businessUnitCode,
    'businessUnitId': businessUnitId,
    'processingDate': processingDate?.toIso8601String(),
    'loginDateTime': loginDateTime?.toIso8601String(),
    'sysUserId': sysUserId,
  };
}