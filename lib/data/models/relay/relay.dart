import 'dart:ui';

import 'package:get/get.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../constants/constants.dart';

part 'relay.g.dart';

@JsonSerializable()
class Relay {
  Relay({
    this.id,
    this.actionTime = 3,
    this.output,
    this.label,
    this.type,
    this.color,
    this.timer,
    this.state,
    this.action,
    this.isLoading= false,
  });

  int? id;
  int actionTime ;
  int? output;
  String? label;
  String? type;
  String? color;
  String? action;
  RelayTimer? timer;
  bool? state;
  bool isLoading ;

  factory Relay.fromJson(Map<String, dynamic> json) => _$RelayFromJson(json);

  Map<String, dynamic> toJson() => _$RelayToJson(this);
}
