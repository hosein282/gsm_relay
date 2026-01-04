import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:shamsi_date/shamsi_date.dart';

part 'log_model.g.dart';

@JsonSerializable()
class LogModel {
  LogModel({
    this.net,
    this.current,
    this.analog,
    this.temps,
    this.inputs,
    this.outputs,
    this.created_at,
    this.timestamp,
    this.spot,

  });
  int? net;
  int? current;
  String? analog;
  List<double>? temps;
  String? inputs;
  String? outputs;
  DateTime? created_at;
  int? timestamp;
  FlSpot? spot;


  factory LogModel.fromJson(Map<String, dynamic> json) => _$LogModelFromJson(json);

  Map<String, dynamic> toJson() => _$LogModelToJson(this);
}
