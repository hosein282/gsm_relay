import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../constants/constants.dart';

part 'timer.g.dart';

@JsonSerializable()
class RelayTimer {
  RelayTimer({
    this.timer,
    this.days,
    this.startH,
    this.startM,
    this.endH,
    this.endM,
    this.perH,
    this.cycleM,
    this.type,
    this.temperature,
    this.tempSensor,
  }){
    if(timer ==null || timer!.isEmpty || timer! == "-" ){
      type = TimerType.disable;
      return;
    }
    if(timer![0] == "t" && timer!.length >1 && timer!.length < 4){
      type = TimerType.cyclic;
      cycleM = int.tryParse(timer!.substring(1))??0;
      return;

    }
      if(timer![0] == "h" || timer![0] == "c"){
        temperature = int.tryParse(timer!.substring(2));
        tempSensor = timer!.substring(1,2);
        type = TimerType.temp;
        return;
      }
      if ( timer != "t" )  {
        days = [];
        List str = timer!.substring(0, timer!.indexOf("/")).split("");
        for (var i in str) {
          days!.add(int.tryParse(i) ?? -1);
        }
      }
      if(timer != "t"){
        String time = timer!.substring(8);

        if (timer?.length == 18) {
          type = TimerType.startStop;
          startH = int.tryParse(time.substring(0, 2)) ?? 0;
          startM = int.tryParse(time.substring(3, 5)) ?? 0;
          endH = int.tryParse(time.substring(5, 7)) ?? 0;
          endM = int.tryParse(time.substring(8, 10)) ?? 0;
        } else if (timer?.length == 16) {
          type = TimerType.interval;

          //***3456/01/00:45
          perH = int.tryParse(time.substring(0, 2)) ?? 0;
          startH = int.tryParse(time.substring(3, 5)) ?? 0;
          startM = int.tryParse(time.substring(6, 8)) ?? 0;
        }
      }else{
        type = TimerType.disable;
      }

  }

  String? timer;
  List<int>? days;
  int? startH;
  int? startM;
  int? endH;
  int? endM;
  TimerType? type;
  int? perH;
  int? cycleM;
  int? temperature;
  String? tempSensor;

  factory RelayTimer.fromJson(Map<String, dynamic> json) => _$RelayTimerFromJson(json);

  Map<String, dynamic> toJson() => _$RelayTimerToJson(this);
}



