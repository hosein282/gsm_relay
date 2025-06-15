// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogModel _$LogModelFromJson(Map<String, dynamic> json) => LogModel(
  net: json['net'] as int?,
  current: json['current'] as int?,
  analog: json['analog'] as String?,
  temps:(json['temps'].runtimeType == List<double>)?
  (json['temps'] as List<double>?):
      (json['temps'] as String?)?.split(",").map((e)=>double.tryParse(e)??0.0).toList(),
  inputs: json['inputs'] as String?,
  outputs: json['outputs'] as String?,
  created_at:
  (json['created_at'].runtimeType == DateTime)?
  (json['created_at'] as DateTime?):
  DateTime.tryParse((json['created_at'] as String?)??""),

);

Map<String, dynamic> _$LogModelToJson(LogModel instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('net', instance.net);
  writeNotNull('current', instance.current);
  writeNotNull('analog', instance.analog);
  writeNotNull('temps', instance.temps);
  writeNotNull('inputs', instance.inputs);
  writeNotNull('outputs', instance.outputs);
  writeNotNull('created_at', instance.created_at);

  return val;
}
