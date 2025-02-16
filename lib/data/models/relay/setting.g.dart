// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************
part of 'setting.dart';

Setting _$SettingFromJson(Map<String, dynamic> json) => Setting(
  callOnAlert: json['callOnAlert'] as bool?,
  hasGSM: json['hasGSM'] as bool?,
  hasWifi: json['hasWifi'] as bool?,
  setting:(json['setting'] as List<bool>?)?.map((e)=>(e)).toList(),
  securityMode: json['securityMode'] as bool?,
  notifySwitchOn: json['notifySwitchOn'] as bool?,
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
  writeNotNull('notifySwitchOn', instance.notifySwitchOn);
  writeNotNull('remoteCount', instance.remoteCount);
  return val;
}
