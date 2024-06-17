import 'dart:async';

import 'package:gsm_relay/data/models/relay/relay.dart';
import 'package:gsm_relay/data/models/relay/timer.dart';

List<Relay> convertToJson(String body) {
  "Lights-t-0=Cooler-***3456/04/01:30-0=Relay 3-0123456/19:0021:30-1=Yard-0123**6/01/00:45-0";
  List<String> relays = body.split("=");

  List<Relay> items = [];
  relays.forEach((relay) {
    Relay model = Relay(label: relay.split("-")[0], timer: RelayTimer(timer: relay.split("-")[1]), state: relay.split("-")[2] == "1");

    items.add(model);
  });



  return items;
}


