import 'dart:ui';

import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'relay.g.dart';

@JsonSerializable()
class Relay {
  Relay({
    this.label,
    this.type,
    this.color,
    this.timer,
    this.state,
    this.isLoading,
  });

  String? label;
  String? type;
  String? color;
  RelayTimer? timer;
  bool? state;
  bool? isLoading;

  factory Relay.fromJson(Map<String, dynamic> json) => _$RelayFromJson(json);

  Map<String, dynamic> toJson() => _$RelayToJson(this);
}
