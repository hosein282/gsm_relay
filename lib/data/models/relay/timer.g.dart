// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RelayTimer _$RelayTimerFromJson(Map<String, dynamic> json) => RelayTimer(
      timer: json['timer'] as String,
  tempSensor: json['tempSensor'] as String,
      days: (json['days'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      startH: (json['startH'] as num?)?.toInt(),
      startM: (json['startM'] as num?)?.toInt(),
      endH: (json['endH'] as num?)?.toInt(),
      endM: (json['endM'] as num?)?.toInt(),
      perH: (json['perH'] as num?)?.toInt(),
  temperature: (json['temperature'] as num?)?.toInt(),
      type: $enumDecodeNullable(_$TimerTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$RelayTimerToJson(RelayTimer instance) {
  final val = <String, dynamic>{
    'timer': instance.timer,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('days', instance.days);
  writeNotNull('startH', instance.startH);
  writeNotNull('startM', instance.startM);
  writeNotNull('endH', instance.endH);
  writeNotNull('endM', instance.endM);
  writeNotNull('perH', instance.perH);
  writeNotNull('tempSensor', instance.tempSensor);
  writeNotNull('temperature', instance.temperature);
  writeNotNull('type', _$TimerTypeEnumMap[instance.type]);
  return val;
}

const _$TimerTypeEnumMap = {
  TimerType.interval: 'interval',
  TimerType.startStop: 'startStop',
  TimerType.disable: 'disable',
};
