// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Input _$InputFromJson(Map<String, dynamic> json) => Input(
      label: json['label'] as String?,
      type: json['type'] as String?,
      color: json['color'] as String?,
      value: json['value'] as String?,
      state: json['state'] as bool?,
      out: (json['out'] as num?)?.toInt(),
      isLoading: json['isLoading'] as bool?,
    );

Map<String, dynamic> _$InputToJson(Input instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('label', instance.label);
  writeNotNull('type', instance.type);
  writeNotNull('color', instance.color);
  writeNotNull('value', instance.value);
  writeNotNull('out', instance.out);
  writeNotNull('state', instance.state);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
