// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwm.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pwm _$PwmFromJson(Map<String, dynamic> json) => Pwm(
  label: json['label'] as String?,
  value: json['value'] as int?,
  isLoading: json['isLoading'] as bool,
);

Map<String, dynamic> _$PwmToJson(Pwm instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('label', instance.label);
  writeNotNull('value', instance.value);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
