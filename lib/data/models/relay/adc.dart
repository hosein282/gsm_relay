import 'package:json_annotation/json_annotation.dart';

part 'adc.g.dart';

@JsonSerializable()
class ADC {
  ADC({
    this.label,
    this.type,
    this.color,
    this.voltage,
    this.state,
    this.isLoading,
  });

  String? label;
  String? type;
  String? color;
  int? voltage;
  bool? state;
  bool? isLoading;

  factory ADC.fromJson(Map<String, dynamic> json) => _$ADCFromJson(json);

  Map<String, dynamic> toJson() => _$ADCToJson(this);
}
