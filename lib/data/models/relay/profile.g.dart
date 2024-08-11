// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Profile _$ProfileFromJson(Map<String, dynamic> json) => Profile(
      name: json['name'] as String?,
  temperature: json['temperature'] as double?,
  signal: json['signal'] as int?,
      operator: json['operator'] as String?,
      phone: json['phone'] as String?,
      relays: (json['relays'] as List<dynamic>?)
          ?.map((e) => Relay.fromJson(e as Map<String, dynamic>))
          .toList(),
      inputs: (json['inputs'] as List<dynamic>?)
          ?.map((e) => Input.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastUpdate: (json['lastUpdate'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProfileToJson(Profile instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('name', instance.name);
  writeNotNull('signal', instance.signal);
  writeNotNull('temperature', instance.temperature);
  writeNotNull('operator', instance.operator);
  writeNotNull('phone', instance.phone);
  writeNotNull('lastUpdate', instance.lastUpdate);
  writeNotNull('relays', instance.relays);
  writeNotNull('inputs', instance.inputs);
  return val;
}
