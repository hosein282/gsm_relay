// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relay.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Relay _$RelayFromJson(Map<String, dynamic> json) => Relay(
      label: json['label'] as String?,
      type: json['type'] as String?,
      color: json['color'] as String?,
      timer: json['timer'] == null
          ? null
          : RelayTimer.fromJson(json['timer'] as Map<String, dynamic>),
      state: json['state'] as bool?,
      isLoading: json['isLoading'] as bool?,
    );

Map<String, dynamic> _$RelayToJson(Relay instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('label', instance.label);
  writeNotNull('type', instance.type);
  writeNotNull('color', instance.color);
  writeNotNull('timer', instance.timer);
  writeNotNull('state', instance.state);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
