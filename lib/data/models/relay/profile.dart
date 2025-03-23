import 'dart:convert';

import 'package:get/get.dart';
import 'package:gsm_relay/data/models/relay/pwm.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/models/relay/scenario.dart';
import 'package:gsm_relay/data/models/relay/setting.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

import 'adc.dart';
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
      this.analog,
        this.temps,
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
      this.pwm,
      this.status,
      this.a_labels,
      this.o_labels,
      this.i_labels,
      this.scenario,
        this.admins
      });

  String? label;
  String? mac;
  String? operator;
  String? model;
  @JsonKey(name: 'signalQ')
  int? signal;
  List<ADC>? analog;
  List<num>? temps;
  num? temp0;
  num? temp1;
  num? temp2;
  String? phone;
  String? email;
  String? outStates;
  String? inStates;
  int? lastUpdate;
  List<Relay>? relays;
  List<Input>? inputs;
  List<Pwm>? pwm;
  List<Scenario>? scenario;
  String? a_labels;
  String? o_labels;
  String? i_labels;
  int? connected;
  Setting? setting;
  String? settingList;
  String? status;
  List<String>? admins;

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
