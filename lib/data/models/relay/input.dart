import 'dart:ui';

import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'input.g.dart';

@JsonSerializable()
class Input {
  Input({
    this.label,
    this.type,
    this.color,
    this.value,
    this.state,
    this.out,
    this.isLoading,
  }){
    if(value != null && value!.isNotEmpty){
      out = (int.tryParse(value!.substring(1))??1)-1;
      type = value!.substring(0,1);
    }
  }

  String? label;
  String? type;
  String? color;
  String? value;
  int? out ;
  bool? state;
  bool? isLoading;

  factory Input.fromJson(Map<String, dynamic> json) => _$InputFromJson(json);

  Map<String, dynamic> toJson() => _$InputToJson(this);
}
