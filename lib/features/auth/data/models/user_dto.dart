import '../../domain/entities/user_entity.dart';

class LoginResponseDto {
  final int statusCode;
  final int status;
  final String message;
  final String? imgBase;
  final String accessToken;
  final String tokenType;
  final UserDto user;
  final UserCenterDto? userCenter;

  const LoginResponseDto({
    required this.statusCode,
    required this.status,
    required this.message,
    this.imgBase,
    required this.accessToken,
    required this.tokenType,
    required this.user,
    this.userCenter,
  });

  factory LoginResponseDto.fromJson(Map<String, dynamic> json) {
    return LoginResponseDto(
      statusCode: json['status_code'] as int? ?? 200,
      status: json['status'] as int? ?? 1,
      message: json['message'] as String? ?? '',
      imgBase: json['img_base'] as String?,
      accessToken: json['access_token'] as String? ?? '',
      tokenType: json['token_type'] as String? ?? 'Bearer',
      user: UserDto.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
      userCenter: json['User Center'] is Map<String, dynamic>
          ? UserCenterDto.fromJson(json['User Center'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Maps raw DTO to clean Domain Entity
  UserEntity toEntity() {
    return UserEntity(
      id: user.id,
      name: user.name,
      email: user.email,
      designation: user.designation?.statusName ?? 'District Coordinator',
      province: user.province?.provinceName ?? 'SINDH',
      district: user.district?.divisionName ?? 'Badin',
      districtId: user.district?.id ?? -1,
      project: user.project?.projectName ?? 'CDC-PTP',
      centerName: userCenter?.centerName ?? 'Rural Health Center',
      centerAddress: userCenter?.centerAddress ?? '',
      token: accessToken,
    );
  }
}

class UserDto {
  final int id;
  final String name;
  final String email;
  final String? phoneNo;
  final int? userType;
  final String? photo;
  final ProvinceDto? province;
  final DistrictDto? district;
  final ProjectDto? project;
  final DesignationDto? designation;

  const UserDto({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNo,
    this.userType,
    this.photo,
    this.province,
    this.district,
    this.project,
    this.designation,
  });

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNo: json['phoneno'] as String?,
      userType: json['user_type'] as int?,
      photo: json['photo'] as String?,
      province: json['province'] is Map<String, dynamic>
          ? ProvinceDto.fromJson(json['province'] as Map<String, dynamic>)
          : null,
      district: json['district'] is Map<String, dynamic>
          ? DistrictDto.fromJson(json['district'] as Map<String, dynamic>)
          : null,
      project: json['project'] is Map<String, dynamic>
          ? ProjectDto.fromJson(json['project'] as Map<String, dynamic>)
          : null,
      designation: json['designation'] is Map<String, dynamic>
          ? DesignationDto.fromJson(json['designation'] as Map<String, dynamic>)
          : null,
    );
  }
}

class ProvinceDto {
  final int id;
  final String provinceName;
  final String? provinceCode;

  const ProvinceDto({
    required this.id,
    required this.provinceName,
    this.provinceCode,
  });

  factory ProvinceDto.fromJson(Map<String, dynamic> json) {
    return ProvinceDto(
      id: json['id'] as int? ?? 0,
      provinceName: json['province_name'] as String? ?? '',
      provinceCode: json['province_code'] as String?,
    );
  }
}

class DistrictDto {
  final int id;
  final String divisionName;
  final String? divisionCode;

  const DistrictDto({
    required this.id,
    required this.divisionName,
    this.divisionCode,
  });

  factory DistrictDto.fromJson(Map<String, dynamic> json) {
    return DistrictDto(
      id: json['id'] as int? ?? 0,
      divisionName: json['division_name'] as String? ?? '',
      divisionCode: json['division_code'] as String?,
    );
  }
}

class ProjectDto {
  final int id;
  final String projectName;
  final String? projectCode;

  const ProjectDto({
    required this.id,
    required this.projectName,
    this.projectCode,
  });

  factory ProjectDto.fromJson(Map<String, dynamic> json) {
    return ProjectDto(
      id: json['id'] as int? ?? 0,
      projectName: json['project_name'] as String? ?? '',
      projectCode: json['project_code'] as String?,
    );
  }
}

class DesignationDto {
  final int id;
  final String statusName;

  const DesignationDto({
    required this.id,
    required this.statusName,
  });

  factory DesignationDto.fromJson(Map<String, dynamic> json) {
    return DesignationDto(
      id: json['id'] as int? ?? 0,
      statusName: json['status_name'] as String? ?? '',
    );
  }
}

class UserCenterDto {
  final int id;
  final String centerName;
  final String? centerAddress;

  const UserCenterDto({
    required this.id,
    required this.centerName,
    this.centerAddress,
  });

  factory UserCenterDto.fromJson(Map<String, dynamic> json) {
    return UserCenterDto(
      id: json['id'] as int? ?? 0,
      centerName: json['center_name'] as String? ?? '',
      centerAddress: json['center_address'] as String?,
    );
  }
}
