import 'package:json_annotation/json_annotation.dart';

part 'model.g.dart';

@JsonSerializable()
class Model {
  Model({
    this.name,
    this.image,
    this.outputs,
    this.inputs,
    this.lastVersion,
    this.forceVersion,
    this.gsm,
    this.wifi,
    this.rf,
    this.temperature
  });
  String? name;
  String? image;
  int? outputs;
  int? inputs;
  int? lastVersion;
  int? forceVersion;
  bool? gsm;
  bool? wifi ;
  bool? rf;
  bool? temperature;

  factory Model.fromJson(Map<String, dynamic> json) => _$ModelFromJson(json);

  Map<String, dynamic> toJson() => _$ModelToJson(this);
}
