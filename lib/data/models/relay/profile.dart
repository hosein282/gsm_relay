import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

import 'input.dart';

part 'profile.g.dart';

@JsonSerializable()
class Profile {
  Profile({
    this.name,
    this.operator,
    this.signal,
    this.temperature,
    this.phone,
    this.relays,
    this.inputs,
    this.lastUpdate,

  });

  String? name;
  String? operator;
  int? signal;
  double? temperature;
  String? phone;
  int? lastUpdate;
  List<Relay>? relays;
  List<Input>? inputs;


  factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileToJson(this);
}
