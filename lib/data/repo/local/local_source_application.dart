import 'package:gsm_relay/data/models/relay/relay.dart';

import '../../models/relay/profile.dart';

abstract class LocalRepositoryApplication {

  saveDeviceData(Profile profile);

  List<Profile>? getDeviceData();

  removeDeviceData(String phone);

  wipe();
}
