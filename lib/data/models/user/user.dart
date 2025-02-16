import 'dart:ui';

import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  User({
    this.id,
    this.username,
    this.password,
    this.phone,
    this.code,

  });

  String? id;
  String? username;
  String? password;

  String? phone;
  int? code;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
