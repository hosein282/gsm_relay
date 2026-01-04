// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Share _$ShareFromJson(Map<String, dynamic> json) => Share(
  owner: json['owner'] as String?,
  shared_with_user_phone: json['shared_with_user_phone'] as String?,
  permission_level: json['permission_level'] as String?,
  timestamp: json['timestamp'] as String?,

);


Map<String, dynamic> _$ShareToJson(Share instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('owner', instance.owner);
  writeNotNull('shared_with_user_phone', instance.shared_with_user_phone);
  writeNotNull('permission_level', instance.permission_level);
  writeNotNull('timestamp', instance.timestamp);
  return val;
}
