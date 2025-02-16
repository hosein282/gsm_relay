import 'dart:async';

import 'package:gsm_relay/data/models/relay/profile.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/models/relay/setting.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';

import 'input.dart';

Profile convertToJson(String body) {// r1-t-0=r2-t-0=r3-0123456/01/00:45-1=r4-t-0=
  "Lights-h36-i-0=Cooler-***3456/04/01:30-s3-0=Relay 3-0123456/19:0021:30-p2-1=Yard-0123**6/01/00:45-i-0";
  List<String> relays = body.split("=");
  String data = relays.last;
  relays.removeLast();


  List<Relay> outputs = [];
  List<Input> inputs = [];
  for (var relay in relays) {
    List l =  relay.split("-");
    if(relay.length>3){
      Relay model = Relay(
          label: l[0],
          type: "switch",
          timer: RelayTimer(timer: l[1]),

          state: l[3] == "1"
      );
      outputs.add(model);
    }
  }
  for (var input in relays) {
    List i =  input.split("-");

    if(input.length>1){
      Input model = Input(
          value: i[2],
          type: i[2][0],
          out:i[2].length > 1 ?     int.tryParse(i[2][1])
                  : null
      );
      inputs.add(model);
    }
  }




return  Profile(
  relays: outputs,
  inputs: inputs,
  temperature: double.tryParse(data.split("/")[0])??99.99,
  operator: data.split("/")[1],
  signal: int.tryParse(data.split("/")[2])??99,
  setting: Setting(
    callOnAlert: (data.split("/")[3] == "1"),
    securityMode: data.split("/")[4] == "1",
    notifySwitchOn: data.split("/")[5] == "1",
    remoteCount: int.tryParse(data.split("/")[6]),
  )
);

}


