// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Model _$ModelFromJson(Map<String, dynamic> json) => Model(
    name: json['name'] as String?,
    image: json['image'] as String?,
    outputs: json['outputs'] as int?,
    inputs: json['inputs'] as int?,
    lastVersion: json['lastVersion'] as int?,
  forceVersion: json['forceVersion'] as int?,
    gsm: json['gsm'] as bool?,
    wifi: json['wifi'] as bool?,
    temperature: json['temperature'] as bool?,
    rf: json['rf'] as bool?,
);

Map<String, dynamic> _$ModelToJson(Model instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('name', instance.name);
  writeNotNull('image', instance.image);
  writeNotNull('outputs', instance.outputs);
  writeNotNull('inputs', instance.inputs);
  writeNotNull('lastVersion', instance.lastVersion);
  writeNotNull('forceVersion', instance.forceVersion);
  writeNotNull('gsm', instance.gsm);
  writeNotNull('wifi', instance.wifi);
  writeNotNull('rf', instance.rf);
  writeNotNull('temperature', instance.temperature);
  return val;
}
