import 'package:gsm_relay/data/models/relay/timer.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../constants/constants.dart';

part 'timer.g.dart';

@JsonSerializable()
class RelayTimer {
  RelayTimer({
    required this.timer,
    this.days,
    this.startH,
    this.startM,
    this.endH,
    this.endM,
    this.perH,
    this.type,
  }){

      if (timer != "t") {
        days = [];
        List str = timer.substring(0, timer.indexOf("/")).split("");
        for (var i in str) {
          days?.add(int.tryParse(i) ?? -1);
        }
      }
      if(timer != "t"){
        String time = timer.substring(8);

        if (timer.length == 18) {
          type = TimerType.startStop.name;
          startH = int.tryParse(time.substring(0, 2)) ?? 0;
          startM = int.tryParse(time.substring(3, 5)) ?? 0;
          endH = int.tryParse(time.substring(5, 7)) ?? 0;
          endM = int.tryParse(time.substring(8, 10)) ?? 0;
        } else if (timer.length == 16) {
          type = TimerType.interval.name
          ;

          //***3456/01/00:45
          perH = int.tryParse(time.substring(0, 2)) ?? 0;
          startH = int.tryParse(time.substring(3, 5)) ?? 0;
          startM = int.tryParse(time.substring(6, 8)) ?? 0;
        }
      }else{
        type = TimerType.disable.name;
      }

  }

  String timer;
  List<int>? days;
  int? startH;
  int? startM;
  int? endH;
  int? endM;
  int? perH;
  String? type;

  factory RelayTimer.fromJson(Map<String, dynamic> json) => _$RelayTimerFromJson(json);

  Map<String, dynamic> toJson() => _$RelayTimerToJson(this);
}



