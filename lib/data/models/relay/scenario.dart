import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';


part 'scenario.g.dart';

@JsonSerializable()
class Scenario {
  Scenario({
    this.input,
    this.outPin,
    this.threshold,
    this.value,
    this.condition,
    this.outState,
    this.outValue,
    this.outType,
    this.key,
    this.isLoading= false,
  }){
    if(value != null && value!.isNotEmpty){
      List data = value!.split(':');
      input = int.tryParse(data[0]);
      condition = data[1];
      threshold = double.tryParse(data[2]);
      outPin = int.tryParse(data[3]);
      outState = data[4] == '1';
      outValue = double.tryParse(data[4]);
      outType = data[5];
      key = data[6];
    }
  }

  int? input;
  int? outPin;
  double? threshold;
  String? value;
  String? key;
  String? condition;
  String? outType;
  bool? outState;
  num? outValue;
  bool isLoading;

  factory Scenario.fromJson(Map<String, dynamic> json) => _$ScenarioFromJson(json);

  Map<String, dynamic> toJson() => _$ScenarioToJson(this);
}
