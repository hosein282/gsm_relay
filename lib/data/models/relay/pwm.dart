
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';


part 'pwm.g.dart';

@JsonSerializable()
class Pwm {
  Pwm({
    this.label,
    this.value,
    this.isLoading= false,
  });

  String? label;
  int? value;
  bool isLoading ;

  factory Pwm.fromJson(Map<String, dynamic> json) => _$PwmFromJson(json);

  Map<String, dynamic> toJson() => _$PwmToJson(this);
}
