import 'package:gsm_relay/data/models/relay/relay.dart';

abstract class LocalRepositoryApplication {

  saveDeviceData(String phone,String name,List<Relay> data);

  List<Map<String,dynamic>>? getDeviceData();

  wipe();
}
