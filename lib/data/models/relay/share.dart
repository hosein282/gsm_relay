import 'package:json_annotation/json_annotation.dart';

part 'share.g.dart';

@JsonSerializable()
class Share {
  Share({
    this.owner,
    this.shared_with_user_phone,
    this.permission_level	,
    this.timestamp,
  });
  String? owner;
  String? shared_with_user_phone ;
  String? permission_level	;
  String? timestamp;


  factory Share.fromJson(Map<String, dynamic> json) => _$ShareFromJson(json);

  Map<String, dynamic> toJson() => _$ShareToJson(this);
}
