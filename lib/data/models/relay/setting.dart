import 'package:json_annotation/json_annotation.dart';

part 'setting.g.dart';

@JsonSerializable()
class Setting {
  Setting({
    this.callOnAlert,
    this.securityMode,
    this.notifyScenarios,
    this.remoteCount,
    this.admins,
    this.hasWifi,
    this.hasGSM,
    this.forceGPRS,
    this.saveLastState,
    this.setting,
  }){
      if(setting!=null &&(setting as String).length == 7){
       securityMode =  setting![0] == "1";
       callOnAlert =  setting![1]=="1";
       notifyScenarios =  setting![2]=="1";
       hasWifi =  setting![3]=="1";
       hasGSM =  setting![4]=="1";
       forceGPRS =  setting![5]=="1";
       saveLastState =  setting![6]=="1";
      }
  }

  bool? callOnAlert;
  bool? hasGSM;
  bool? securityMode;
  bool? notifyScenarios;
  bool? hasWifi;
  bool? saveLastState;
  bool? forceGPRS;
  int? remoteCount ;
  List<String>? admins ;
  String? setting ;


  factory Setting.fromJson(Map<String, dynamic> json) => _$SettingFromJson(json);

  Map<String, dynamic> toJson() => _$SettingToJson(this);
}
