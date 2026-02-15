// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] as String?,
      email: json['email'] as String?,
      fullName: json['fullName'] as String?,
      username: json['username'] as String?,
      password: json['password'] as String?,
      phone: json['phone'] as String?,
      token: json['token'] as String?,
      code: (json['code'] as num?)?.toInt(),
      status: json['status'] as String?,
      avatar: json['avatar'] as String?,
      isActive: json['isActive'] as bool?,
      role: json['role'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
      state: json['state'] as int?,
      province: json['province'] as String?,
      groupName: json['groupName'] as String?,
      nationalCode: json['nationalCode'] as String?,
      totalDonated: (json['totalDonated'] as num?)?.toDouble(),
      donationCount: (json['donationCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserToJson(User instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('email', instance.email);
  writeNotNull('token', instance.token);
  writeNotNull('username', instance.username);
  writeNotNull('password', instance.password);
  writeNotNull('fullName', instance.fullName);
  writeNotNull('code', instance.code);
  writeNotNull('status', instance.status);
  writeNotNull('role', instance.role);
  writeNotNull('createdAt', instance.createdAt);
  writeNotNull('updatedAt', instance.updatedAt);
  writeNotNull('phone', instance.phone);
  writeNotNull('avatar', instance.avatar);
  writeNotNull('isActive', instance.isActive);
  writeNotNull('totalDonated', instance.totalDonated);
  writeNotNull('donationCount', instance.donationCount);
  writeNotNull('state', instance.state);
  writeNotNull('province', instance.province);
  writeNotNull('groupName', instance.groupName);
  writeNotNull('nationalCode', instance.nationalCode);
  return val;
}
