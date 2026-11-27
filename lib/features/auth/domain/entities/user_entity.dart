class UserEntity {
  final int id;
  final String name;
  final String email;
  final String designation;
  final String province;
  final String district;
  final int districtId;
  final String project;
  final String centerName;
  final String centerAddress;
  final String token;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.designation,
    required this.province,
    required this.district,
    required this.districtId,
    required this.project,
    required this.centerName,
    required this.centerAddress,
    required this.token,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'designation': designation,
      'province': province,
      'district': district,
      'districtId': districtId,
      'project': project,
      'centerName': centerName,
      'centerAddress': centerAddress,
      'token': token,
    };
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      designation: json['designation'] as String? ?? 'District Coordinator',
      province: json['province'] as String? ?? '',
      district: json['district'] as String? ?? '',
      districtId: json['districtId'] as int? ?? 4,
      project: json['project'] as String? ?? '',
      centerName: json['centerName'] as String? ?? '',
      centerAddress: json['centerAddress'] as String? ?? '',
      token: json['token'] as String? ?? '',
    );
  }
}
