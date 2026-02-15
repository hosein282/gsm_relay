import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  User({
    this.id,
    this.email,
    this.fullName,
    this.username,
    this.password,
    this.phone,
    this.token,
    this.code,
    this.status,
    this.avatar,
    this.isActive,
    this.role,
    this.createdAt,
    this.updatedAt,
    this.totalDonated,
    this.donationCount,
    this.state,
    this.province,
    this.groupName,
    this.nationalCode,

  });

  String? id;
  String? email;
  String? token;
  String? username;
  String? password;
  String? fullName;
  int? code;
  int? state;
  String? province;
  String? groupName;
  String? nationalCode;

  String? status;
  String? role;
  String? createdAt;
  String? updatedAt;
  String? phone;
  String? avatar;
  bool? isActive;

  double? totalDonated;
  int? donationCount;
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
