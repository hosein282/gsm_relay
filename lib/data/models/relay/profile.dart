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
      this.id,
      this.mac,
      this.owner,
      this.operator,
      this.model,
        this.net,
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
      this.version,
        this.admins
      });

  String? label;
  String? mac;
  String? owner;
  String? operator;
  String? model;
  @JsonKey(name: 'signalQ')
  int? signal;
  int? id;
  int? net;
  @JsonKey(name: 'ver')
  int? version;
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


  Map<String, dynamic> toJson() => _$ProfileToJson(this);
}
