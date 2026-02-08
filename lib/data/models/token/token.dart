import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';

part 'token.g.dart';

@JsonSerializable()
class Token {
  Token({
    this.accessToken,
    this.refreshToken

  });

  String? accessToken;
  String? refreshToken;


  factory Token.fromJson(Map<String, dynamic> json) => _$TokenFromJson(json);

  Map<String, dynamic> toJson() => _$TokenToJson(this);
}
