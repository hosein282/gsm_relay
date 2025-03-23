// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ADC _$ADCFromJson(Map<String, dynamic> json) => ADC(
  label: json['label'] as String?,
  type: json['type'] as String?,
  color: json['color'] as String?,
  voltage: json['voltage'] as int?,
  state: json['state'] as bool?,
  isLoading: json['isLoading'] as bool?,
);

Map<String, dynamic> _$ADCToJson(ADC instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('label', instance.label);
  writeNotNull('type', instance.type);
  writeNotNull('color', instance.color);
  writeNotNull('voltage', instance.voltage);
  writeNotNull('state', instance.state);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
