// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Profile _$ProfileFromJson(Map<String, dynamic> json) => Profile(
    label: json['label'] as String?,
      mac: json['mac'] as String?,
      model: json['model'] as String?,
      outStates: json['outStates'] as String?,
    inStates: json['inStates'] as String?,
  connected: json['connected'] as int?,
  temperature: json['temperature'] as int?,
  signal: json['signalQ'] as int?,
      operator: json['operator'] as String?,
      phone: json['phone'] as String?,
    email: json['email'] as String?,
    status: json['status'] as String?,
      relays: (json['relays'] as List<dynamic>?)
          ?.map((e) => Relay.fromJson(e as Map<String, dynamic>))
          .toList(),
      inputs: (json['inputs'] as List<dynamic>?)
          ?.map((e) => Input.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastUpdate: (json['lastUpdate'] as num?)?.toInt(),
  // setting: json['setting'] == null || (json['setting'] as String) == ""
  //     ? null
  //     :
  // Setting.fromJson(
  //     json['setting'] as dynamic,
  // ),
    settingList:  json['setting'] as dynamic
    );

Map<String, dynamic> _$ProfileToJson(Profile instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('label', instance.label);
  writeNotNull('mac', instance.mac);
  writeNotNull('model', instance.model);
  writeNotNull('outStates', instance.outStates);
  writeNotNull('inStates', instance.inStates);
  writeNotNull('connected', instance.connected);
  writeNotNull('signalQ', instance.signal);
  writeNotNull('temperature', instance.temperature);
  writeNotNull('operator', instance.operator);
  writeNotNull('phone', instance.phone);
  writeNotNull('email', instance.email);
  writeNotNull('lastUpdate', instance.lastUpdate);
  writeNotNull('relays', instance.relays);
  writeNotNull('inputs', instance.inputs);
  writeNotNull('status', instance.status);
  writeNotNull('setting', instance.setting);
  writeNotNull('settingList', instance.settingList);
  return val;
}
