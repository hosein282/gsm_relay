import 'package:gsm_relay/data/models/relay/log_model.dart';
import 'package:gsm_relay/data/models/relay/relay.dart';

import '../../models/relay/profile.dart';
import '../../models/token/token.dart';
import '../../models/user/user.dart';

abstract class LocalRepositoryApplication {

  saveUser(User user);

  User? getUser();
  saveDeviceData(Profile profile,String userId);

  List<Profile>? getDeviceData(String userId);

  removeDeviceData(String phone);

  saveToken(String token);
  saveRefreshToken(String token);
  String? getRefreshToken();

  String? getToken();

   saveLogs(List<LogModel> list);
  Future<List<LogModel>> loadLogs();
  clearLogs();

  wipe();
}
