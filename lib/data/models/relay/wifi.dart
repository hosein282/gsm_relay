import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';



part 'wifi.g.dart';

@JsonSerializable()
class Wifi {
  Wifi({
    this.ssid,
    this.bssid,
    this.password

  });

  String? ssid;
  String? bssid;
  String? password;

  factory Wifi.fromJson(Map<String, dynamic> json) => _$WifiFromJson(json);

  Map<String, dynamic> toJson() => _$WifiToJson(this);
}
