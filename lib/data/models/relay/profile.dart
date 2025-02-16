import 'package:get/get.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/models/relay/setting.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

import 'input.dart';

part 'profile.g.dart';

@JsonSerializable()
class Profile {
  Profile(
      {this.label,
      this.mac,
      this.operator,
      this.model,
      this.signal,
      this.temperature,
      this.phone,
      this.email,
      this.relays,
      this.inputs,
      this.lastUpdate,
      this.setting,
      this.settingList,
      this.connected,
      this.outStates,
      this.inStates,
      this.status
      });

  String? label;
  String? mac;
  String? operator;
  String? model;
  @JsonKey(name: 'signalQ')
  int? signal;
  num? temperature;
  String? phone;
  String? email;
  String? outStates;
  String? inStates;
  int? lastUpdate;
  List<Relay>? relays;
  List<Input>? inputs;
  int? connected;
  Setting? setting;
  String? settingList;
  String? status;

  factory Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

  // factory Profile.fromModel(String model){
  //   String outStates =  '';
  //   String inStates = '';
  //   switch (model){
  //     case 'G84-T' :
  //       outStates = '00000000';
  //       inStates = '0000';
  //       break;
  //     case 'G44-T' :
  //       outStates = '0000';
  //       inStates = '0000';
  //       break;
  //   }
  //
  //   return Profile(model: model);
  // }

  Map<String, dynamic> toJson() => _$ProfileToJson(this);
}
