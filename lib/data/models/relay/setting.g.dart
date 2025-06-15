// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************
part of 'setting.dart';

Setting _$SettingFromJson(Map<String, dynamic> json) => Setting(
  callOnAlert: json['callOnAlert'] as bool?,
  hasGSM: json['hasGSM'] as bool?,
  hasWifi: json['hasWifi'] as bool?,
  setting:(json['setting'] as String?),
  securityMode: json['securityMode'] as bool?,
  notifyScenarios: json['notifyScenarios'] as bool?,
  forceGPRS: json['forceGPRS'] as bool?,
  saveLastState: json['saveLastState'] as bool?,
  remoteCount: json['remoteCount'] as int?,
  admins: (json['admins'] as List<String>?)
      ?.map((e) => (e))
      .toList(),
);

Map<String, dynamic> _$SettingToJson(Setting instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('hasGSM', instance.hasGSM);
  writeNotNull('hasWifi', instance.hasWifi);
  writeNotNull('setting', instance.setting);
  writeNotNull('admins', instance.admins);
  writeNotNull('callOnAlert', instance.callOnAlert);
  writeNotNull('securityMode', instance.securityMode);
  writeNotNull('notifyScenarios', instance.notifyScenarios);
  writeNotNull('forceGPRS', instance.forceGPRS);
  writeNotNull('saveLastState', instance.saveLastState);
  writeNotNull('remoteCount', instance.remoteCount);
  return val;
}
