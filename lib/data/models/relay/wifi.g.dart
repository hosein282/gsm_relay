// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wifi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************


Wifi _$WifiFromJson(Map<String, dynamic> json) => Wifi(

  ssid: json['ssid'] as String?,
  bssid: json['bssid'] as String?,
  password: json['password'] as String?,

);

Map<String, dynamic> _$WifiToJson(Wifi instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('ssid', instance.ssid);
  writeNotNull('bssid', instance.bssid);
  writeNotNull('password', instance.password);

  return val;
}
