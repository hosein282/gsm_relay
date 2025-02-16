import 'package:json_annotation/json_annotation.dart';

part 'setting.g.dart';

@JsonSerializable()
class Setting {
  Setting({
    this.callOnAlert,
    this.securityMode,
    this.notifySwitchOn,
    this.remoteCount,
    this.admins,
    this.hasWifi,
    this.hasGSM,
    this.setting,
  }){
      if(setting!=null &&(setting as List<bool>).length == 5){
       callOnAlert =  setting![0];
       securityMode =  setting![1];
       notifySwitchOn =  setting![2];
       hasWifi =  setting![3];
       hasGSM =  setting![4];
      }
  }

  bool? callOnAlert;
  bool? hasGSM;
  bool? securityMode;
  bool? notifySwitchOn;
  bool? hasWifi;
  int? remoteCount ;
  List<String>? admins ;
  List<bool>? setting ;


  factory Setting.fromJson(Map<String, dynamic> json) => _$SettingFromJson(json);

  Map<String, dynamic> toJson() => _$SettingToJson(this);
}
