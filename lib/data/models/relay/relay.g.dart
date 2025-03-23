// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relay.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Relay _$RelayFromJson(Map<String, dynamic> json) => Relay(
      id: json['id'] as int?,
      output: json['output'] as int?,
      actionTime: json['actionTime'] as int,
      label: json['label'] as String?,
      type: json['type'] ?? TimerType.disable.name,
      color: json['color'] as String?,
      action: json['action'] as String?,
      timer:
          // json['timer'] == null || (json['timer']as String).trim().isEmpty
          //     ?
          (json['timer'] is Map) ?
          RelayTimer(timer: json['timer']['timer'] ?? "") :
          RelayTimer(timer: json['timer'] ?? ""),
      // : json['timer'].runtimeType.toString() == "String"
      //     ? RelayTimer(timer: json['timer']??"")
      //     : RelayTimer.fromJson(json['timer'] as Map<String, dynamic>),
      state: json['state'] as bool?,
      isLoading: json['isLoading'] as bool,
    );

Map<String, dynamic> _$RelayToJson(Relay instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('actionTime', instance.actionTime);
  writeNotNull('output', instance.output);
  writeNotNull('label', instance.label);
  writeNotNull('action', instance.action);
  writeNotNull('type', instance.type);
  writeNotNull('color', instance.color);
  writeNotNull('timer', instance.timer);
  writeNotNull('state', instance.state);
  writeNotNull('isLoading', instance.isLoading);
  return val;
}
