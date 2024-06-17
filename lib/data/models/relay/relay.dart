import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'relay.g.dart';

@JsonSerializable()
class Relay {
  Relay({
    this.label,
    this.timer,
    this.state,
    this.isLoading,
  });

  String? label;
  RelayTimer? timer;
  bool? state;
  bool? isLoading;

  factory Relay.fromJson(Map<String, dynamic> json) => _$RelayFromJson(json);

  Map<String, dynamic> toJson() => _$RelayToJson(this);
}
