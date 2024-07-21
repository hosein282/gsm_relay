// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relay.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Relay _$RelayFromJson(Map<String, dynamic> json) => Relay(
      label: json['label'] as String?,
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
  writeNotNull('timer', instance.timer);
  writeNotNull('state', instance.state);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
