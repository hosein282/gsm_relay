import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';


part 'scenario.g.dart';

@JsonSerializable()
class Scenario {
  Scenario({
    this.inType,
    this.input,
    this.outPin,
    this.threshold,
    this.value,
    this.condition,
    this.outState,
    this.active,
    this.outValue,
    this.outType,
    this.key,
    this.isLoading= false,
  }){
    if(value != null && value!.isNotEmpty){
      List data = value!.split(':');
      inType = data[0][0];
      input = int.tryParse(data[0][2]);
      condition = data[1];
      threshold = double.tryParse(data[2]);
      outPin = int.tryParse(data[3]);
      outState = data[4] == '1';
      outValue = double.tryParse(data[4]);
      outType = data[5];
      active = (data[6]??"1") == "1";
      key = data[7];

    }
  }

  int? input;
  int? outPin;
  double? threshold;
  String? value;
  String? inType;
  String? key;
  String? condition;
  String? outType;
  bool? active;
  bool? outState;
  num? outValue;
  bool isLoading;

  factory Scenario.fromJson(Map<String, dynamic> json) => _$ScenarioFromJson(json);

  Map<String, dynamic> toJson() => _$ScenarioToJson(this);
}
