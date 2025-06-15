// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scenario.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Scenario _$ScenarioFromJson(Map<String, dynamic> json) => Scenario(
  inType: json['inType'] as String?,
  input: json['input'] as int?,
  outPin: json['outPin'] as int?,
  outValue: json['outValue'] as num?,
  threshold: json['threshold'] as double?,
  value: json['value'] as String?,
  outType: json['outType'] as String?,
  key: json['key'] as String?,
  condition: json['condition'] as String?,
  outState: json['outState'] as bool?,
  active: json['active'] as bool?,
  isLoading: json['isLoading'] as bool,
);


Map<String, dynamic> _$ScenarioToJson(Scenario instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('inType', instance.inType);
  writeNotNull('input', instance.input);
  writeNotNull('outPin', instance.outPin);
  writeNotNull('outValue', instance.outValue);
  writeNotNull('outType', instance.outType);
  writeNotNull('threshold', instance.threshold);
  writeNotNull('value', instance.value);
  writeNotNull('key', instance.key);
  writeNotNull('condition', instance.condition);
  writeNotNull('active', instance.active);
  writeNotNull('outState', instance.outState);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
