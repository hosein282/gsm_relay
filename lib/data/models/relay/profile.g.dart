// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Profile _$ProfileFromJson(Map<String, dynamic> json) => Profile(
    id: json['id'] as int?,
    label: json['label'] as String?,
    mac: json['mac'] as String?,
    owner: json['owner'] as String?,
    model: json['model'] as String?,
    outStates: json['outStates'] as String?,
    inStates: json['inStates'] as String?,
    connected: json['connected'] as int?,
    net: json['net'] as int?,
    version: json['ver'] as int?,
    signal: json['signalQ'] as int?,
    operator: json['operator'] as String?,
    a_labels: json['a_labels'] as String?,
    o_labels: json['o_labels'] as String?,
    i_labels: json['i_labels'] as String?,
    phone: json['phone'] as String?,
    email: json['email'] as String?,
    analog: (json['analog'].runtimeType == List)
        ? [...json['analog'].map((e) => ADC(label: e['label'] ?? "", voltage: e['voltage'] ?? 0.0))]
        : (json['analog'] as String?)?.split(',').map((e) => ADC(voltage: int.tryParse(e))).toList(),
    status: json['status'] as String?,
    relays: (json['relays'] as List<dynamic>?)?.map((e) => Relay.fromJson(e as Map<String, dynamic>)).toList(),
    scenario: (json['scenario'] as List<dynamic>?)?.map((e) => Scenario.fromJson(e as Map<String, dynamic>)).toList(),
    inputs: (json['inputs'] as List<dynamic>?)?.map((e) => Input.fromJson(e as Map<String, dynamic>)).toList(),
    admins: (json['admins'] as List<dynamic>?)?.map((e) => e.toString()).toList(), //String?)?.split(",").map((e) => e != "null" ? e : "").toList(),
    pwm: ((json['pwm'].toString()).length == 1)
        ? [Pwm(value: int.tryParse(json['pwm'] ?? "0"))]
        : (json['pwm'] as String?)?.split(',').map((e) => Pwm(value: int.tryParse(e))).toList(),
    lastUpdate: (json['lastUpdate'] as num?)?.toInt(),
    setting: (json['setting'].runtimeType == String) ? Setting(setting: json['setting'])  :
    (json['setting'].runtimeType == Map) ? Setting.fromJson((json['setting']))  : null      ,
    settingList: json['settingList'] as dynamic);

Map<String, dynamic> _$ProfileToJson(Profile instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('label', instance.label);
  writeNotNull('mac', instance.mac);
  writeNotNull('owner', instance.owner);
  writeNotNull('net', instance.net);
  writeNotNull('ver', instance.version);
  writeNotNull('model', instance.model);
  writeNotNull('outStates', instance.outStates);
  writeNotNull('inStates', instance.inStates);
  writeNotNull('connected', instance.connected);
  writeNotNull('signalQ', instance.signal);
  writeNotNull('temps', instance.temps);
  writeNotNull('operator', instance.operator);
  writeNotNull('a_labels', instance.a_labels);
  writeNotNull('o_labels', instance.o_labels);
  writeNotNull('i_labels', instance.i_labels);
  writeNotNull('phone', instance.phone);
  writeNotNull('email', instance.email);
  writeNotNull('lastUpdate', instance.lastUpdate);
  writeNotNull('analog', instance.analog);
  writeNotNull('relays', instance.relays);
  writeNotNull('inputs', instance.inputs);
  writeNotNull('status', instance.status);
  writeNotNull('setting', instance.setting);
  writeNotNull('settingList', instance.settingList);
  writeNotNull('scenario', instance.scenario);
  writeNotNull('admins', instance.admins);
  return val;
}
