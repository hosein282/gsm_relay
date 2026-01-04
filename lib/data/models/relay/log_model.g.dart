// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogModel _$LogModelFromJson(Map<String, dynamic> json) {
  DateTime? date =
  (json['created_at'].runtimeType == DateTime) ?
  (json['created_at'] as DateTime?):
  DateTime.tryParse((json['created_at'] as String?) ?? "");
  int time = date?.millisecondsSinceEpoch??0;
 return LogModel(
    net: json['net'] as int?,
    current: json['current'] as int?,
    analog: json['analog'] as String?,
    temps: (json['temps'].runtimeType == String) ?
    (json['temps'] as String?)?.split(",").map((e) => double.tryParse(e) ?? 0.0).toList():
    (json['temps'] as List?)?.map((e)=>double.tryParse(e.toString())??-127).toList() ,
    inputs: json['inputs'] as String?,
    outputs: json['outputs'] as String?,
    created_at: date,
    timestamp: (json['timestamp'].runtimeType == int) ?
    (json['timestamp'] as int) :
    time,
  );
}

Map<String, dynamic> _$LogModelToJson(LogModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('net', instance.net);
  writeNotNull('current', instance.current);
  writeNotNull('timestamp', instance.timestamp);
  writeNotNull('analog', instance.analog);
  writeNotNull('temps', instance.temps);
  writeNotNull('inputs', instance.inputs);
  writeNotNull('outputs', instance.outputs);
  writeNotNull('created_at', instance.created_at);

  return val;
}
